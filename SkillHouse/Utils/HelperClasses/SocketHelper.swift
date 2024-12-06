//
//  SocketHelper.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 26/11/24.
//

import Foundation
import UIKit
//import SocketIO
import PusherSwift
//
//class SocketManagerService {
//    static let shared = SocketManagerService() // Singleton instance
//
//    private var manager: SocketManager
//    private var socket: SocketIOClient
//
//    private init() {
//        // Replace "http://localhost:3000" with your server's URL
//        manager = SocketManager(socketURL: URL(string: "http://localhost:3000")!, config: [.log(true), .compress])
//        socket = manager.defaultSocket
//    }
//
//    func connect() {
//        socket.connect()
//        socket.on(clientEvent: .connect) { data, ack in
//            print("Socket connected")
//        }
//
//        socket.on(clientEvent: .disconnect) { data, ack in
//            print("Socket disconnected")
//        }
//    }
//
//    func disconnect() {
//        socket.disconnect()
//    }
//
//    func emit(event: String, data: [String: Any]) {
//        socket.emit(event, data)
//    }
//
//    func on(event: String, completion: @escaping ([Any], SocketAckEmitter) -> Void) {
//        socket.on(event, callback: completion)
//    }
//}

import PusherSwift

protocol PusherManagerServiceDelgate: AnyObject {
    func pusherManagerDidConnect(_ manager: PusherManagerService)
    func pusherManagerDidDisconnect(_ manager: PusherManagerService)
}

class PusherManagerService: PusherDelegate {
    static let shared = PusherManagerService() // Singleton instance

    var pusher: Pusher
    var subscribedChannels: [String: PusherChannel] = [:]
    var isConnected: Bool = false // Tracks connection status
    var delegate: PusherManagerServiceDelgate?

    private init() {
        // Replace "YOUR_APP_KEY" and "YOUR_CLUSTER" with your Pusher app details
        let options = PusherClientOptions(
            authMethod: .endpoint(authEndpoint: "https://tradehook.com.au/messages/api/chat/auth"),
            host: .host("tradehook.com.au"),
            useTLS: true
        )
        pusher = Pusher(key: PUSHER_APP_KEY, options: options)
        pusher.delegate = self // Set the delegate
    }

    // MARK: - Connect to Pusher
    func connect() {
        pusher.connect()
    }

    // MARK: - Disconnect from Pusher
    func disconnect() {
        pusher.disconnect()
        print("Pusher disconnected")
    }

    // MARK: - PusherDelegate Methods
    func changedConnectionState(from old: ConnectionState, to new: ConnectionState) {
        print("Connection state changed from \(old.stringValue()) to \(new.stringValue())")
            
        // Update isConnected based on the connection state
        if new == .connected {
            isConnected = true
            print("Pusher successfully connected!")
            delegate?.pusherManagerDidConnect(self)
        } else {
            isConnected = false
            print("Pusher not connected: \(new.stringValue())")
            delegate?.pusherManagerDidDisconnect(self)
        }
    }

    func failedToSubscribeToChannel(name: String, response: URLResponse?, data: String?, error: NSError?) {
        print("Failed to subscribe to channel \(name): \(error?.localizedDescription.localized ?? "Unknown error")")
    }

    func debugLog(message: String) {
        print("Pusher Debug Log: \(message)")
    }

    // MARK: - Subscribe to a Channel
    func subscribe(to channelName: String) -> PusherChannel? {
        guard subscribedChannels[channelName] == nil else {
            print("Already subscribed to \(channelName)")
            return subscribedChannels[channelName]
        }

        let channel = pusher.subscribe(channelName)
        subscribedChannels[channelName] = channel

        print("Subscribed to \(channelName)")
        return channel
    }

    // MARK: - Unsubscribe from a Channel
    func unsubscribe(from channelName: String) {
        if let channel = subscribedChannels[channelName] {
            pusher.unsubscribe(channelName)
            subscribedChannels[channelName] = nil
            print("Unsubscribed from \(channelName)")
        } else {
            print("Not subscribed to \(channelName)")
        }
    }

    // MARK: - Bind to an Event
    func bind(to channelName: String, eventName: String, callback: @escaping (Any?) -> Void) {
        guard let channel = subscribedChannels[channelName] else {
            print("Channel \(channelName) is not subscribed")
            return
        }

        channel.bind(eventName: eventName) { data in
            callback(data)
        }

        print("Bound to event \(eventName) on channel \(channelName)")
    }
    
    func triggerClientEvent(on channelName: String, eventName: String, data: [String: Any]) {
        guard let channel = subscribedChannels[channelName] else {
            print("Channel \(channelName) is not subscribed")
            return
        }
        
        channel.trigger(eventName: eventName, data: data)
        print("Client event \(eventName) triggered on \(channelName)")
    }
    
    func isChannelSubscribed(channelName: String) -> Bool {
        // Check if the channel exists in the subscribed channels list
        if let _ = pusher.connection.channels.find(name: channelName) {
            return true
        }
        return false
    }
}
