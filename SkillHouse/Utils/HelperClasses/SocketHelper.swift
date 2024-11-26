//
//  SocketHelper.swift
//  SkillHouse
//
//  Created by Jigar Sojitra on 26/11/24.
//

import Foundation
import UIKit
import SocketIO

class SocketManagerService {
    static let shared = SocketManagerService() // Singleton instance

    private var manager: SocketManager
    private var socket: SocketIOClient

    private init() {
        // Replace "http://localhost:3000" with your server's URL
        manager = SocketManager(socketURL: URL(string: "http://localhost:3000")!, config: [.log(true), .compress])
        socket = manager.defaultSocket
    }

    func connect() {
        socket.connect()
        socket.on(clientEvent: .connect) { data, ack in
            print("Socket connected")
        }

        socket.on(clientEvent: .disconnect) { data, ack in
            print("Socket disconnected")
        }
    }

    func disconnect() {
        socket.disconnect()
    }

    func emit(event: String, data: [String: Any]) {
        socket.emit(event, data)
    }

    func on(event: String, completion: @escaping ([Any], SocketAckEmitter) -> Void) {
        socket.on(event, callback: completion)
    }
}
