//
//  SocketHelper.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 26/11/24.
//

import Foundation
import UIKit
import PusherSwift


import PusherSwift

protocol PusherManagerServiceDelgate: AnyObject {
    func pusherManagerDidConnect(_ manager: PusherManagerService)
    func pusherManagerDidDisconnect(_ manager: PusherManagerService)
}

class PusherManagerService: PusherDelegate {
    weak var globalDelegate: PusherManagerServiceDelgate? // Global delegate (e.g., AppDelegate)
    private var controllerDelegates: [WeakRef<AnyObject>] = [] // Weak reference for controllers
    
    static let shared = PusherManagerService() // Singleton instance

    var pusher: Pusher
    var subscribedChannels: [String: PusherChannel] = [:]
    var isConnected: Bool = false // Tracks connection status
    var delegate: PusherManagerServiceDelgate?

    init() {
        // Replace "YOUR_APP_KEY" with your actual Pusher app key
        let options = PusherClientOptions(
            authMethod: .endpoint(authEndpoint: "https://tradehook.com.au/messages/api/chat/auth"), // Auth endpoint
            host: .host("tradehook.com.au"), // Your server's host
            useTLS: true // Ensure secure connection
        )
        
        // Initialize Pusher with the provided options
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
        switch new {
        case .connected:
            globalDelegate?.pusherManagerDidConnect(self)
            notifyDelegates { ($0 as? PusherManagerServiceDelgate)?.pusherManagerDidConnect(self) }
        case .disconnected:
            globalDelegate?.pusherManagerDidDisconnect(self)
            notifyDelegates { ($0 as? PusherManagerServiceDelgate)?.pusherManagerDidDisconnect(self) }
        default:
            break
        }
    }

    func failedToSubscribeToChannel(name: String, response: URLResponse?, data: String?, error: NSError?) {
        print("Failed to subscribe to channel \(name): \(error?.localizedDescription ?? "Unknown error")")
        
        if let response = response {
            print("Response: \(response)")
        }
        if let data = data {
            print("Data: \(data)")
        }
    }

    func debugLog(message: String) {
        print("Pusher Debug Log: \(message)")
    }

    // MARK: - Subscribe to a Channel
    func subscribe(to channelName: String) -> PusherChannel? {
        // Check if already subscribed to this channel
        guard subscribedChannels[channelName] == nil else {
            print("Already subscribed to \(channelName)")
            return subscribedChannels[channelName]
        }

        // Wrap the auth token into PusherAuth object
//        let pusherAuth = PusherAuth(auth: auth)
        
        // Log the auth token to verify it's being passed correctly
//        print("Subscribing to \(channelName) with auth: \(auth)")

        // Subscribe to the channel with the custom auth
        let channel = pusher.subscribeToPresenceChannel(channelName: channelName)
        subscribedChannels[channelName] = channel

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
    func bind(to channelName: String, eventName: String, callback: @escaping (PusherEvent?) -> Void) {
        guard let channel = subscribedChannels[channelName] else {
            print("Channel \(channelName) is not subscribed")
            return
        }

        channel.bind(eventName: eventName) { data in
            callback(data)
        }

        print("Bound to event \(eventName) on channel \(channelName)")
    }

    // MARK: - Trigger Client Event
    func triggerClientEvent(on channelName: String, eventName: String, data: [String: Any]) {
        guard let channel = subscribedChannels[channelName] else {
            print("Channel \(channelName) is not subscribed")
            return
        }
        
        channel.trigger(eventName: eventName, data: data)
        print("Client event \(eventName) triggered on \(channelName)")
    }

    // MARK: - Check if a Channel is Subscribed
    func isChannelSubscribed(channelName: String) -> Bool {
        // Check if the channel exists in the subscribed channels list
        if let _ = pusher.connection.channels.find(name: channelName) {
            return true
        }
        return false
    }
    
    // MARK: - Add/Remove Controller Delegates
    func addDelegate(_ delegate: AnyObject) {
        if !controllerDelegates.contains(where: { $0.value === delegate }) {
            controllerDelegates.append(WeakRef(value: delegate))
        }
    }
    
    func removeDelegate(_ delegate: AnyObject) {
        controllerDelegates.removeAll { $0.value === delegate }
    }
    
    // Notify all delegates
    private func notifyDelegates(_ action: (AnyObject) -> Void) {
        for delegate in controllerDelegates {
            if let strongDelegate = delegate.value {
                action(strongDelegate)
            }
        }
    }
}
