//
//  FavoritesStore.swift
//  CricPulse
//
//  Created by Maharshi Trivedi
//

import Foundation
import SwiftUI
import FirebaseCore
import FirebaseFirestore

@MainActor
final class FavoritesStore: ObservableObject {

    @AppStorage("favoriteMatchIds") private var favoriteIdsStorage: String = ""

    @Published private(set) var favoriteIds: Set<String> = []

    private var db: Firestore? {
        guard FirebaseApp.app() != nil else {
            return nil
        }
        return Firestore.firestore()
    }

    private let collectionName = "favorites"
    private let documentId = "default"

    init() {
        loadFromLocalStorage()

        if FirebaseApp.app() != nil {
            loadFromRemote()
        } else {
            print("Firebase not configured yet (probably Preview). Skipping remote load.")
        }
    }

   

    func isFavorite(match: Match) -> Bool {
        favoriteIds.contains(match.id)
    }

    func toggleFavorite(match: Match) {
        if favoriteIds.contains(match.id) {
            favoriteIds.remove(match.id)
        } else {
            favoriteIds.insert(match.id)
        }

   
        saveToLocalStorage()

        
        saveToRemote()
    }


    private func loadFromLocalStorage() {
        let parts = favoriteIdsStorage
            .split(separator: ",")
            .map { String($0) }
        favoriteIds = Set(parts)
    }

    private func saveToLocalStorage() {
        favoriteIdsStorage = favoriteIds.joined(separator: ",")
    }

    private func loadFromRemote() {
        guard let db = db else {
            print("Firestore not available (loadFromRemote). Skipping.")
            return
        }

        let docRef = db.collection(collectionName).document(documentId)

        docRef.getDocument { [weak self] snapshot, error in
            guard let self = self else { return }

            if let error = error {
                print("Error loading favorites from Firestore:", error.localizedDescription)
                return
            }

            guard
                let data = snapshot?.data(),
                let ids = data["ids"] as? [String]
            else {
                return
            }

            self.favoriteIds = Set(ids)
            self.saveToLocalStorage()
        }
    }

    private func saveToRemote() {
        guard let db = db else {
            print("Firestore not available (saveToRemote). Skipping.")
            return
        }

        let idsArray = Array(favoriteIds)
        let docRef = db.collection(collectionName).document(documentId)

        docRef.setData(["ids": idsArray]) { error in
            if let error = error {
                print("Error saving favorites to Firestore:", error.localizedDescription)
            } else {
                print("Favorites successfully saved to Firestore")
            }
        }
    }
}

