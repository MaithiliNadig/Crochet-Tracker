//
//  FirestoreManager.swift
//  Crochet Tracker
//
//  Created by Maithili Nadig on 7/22/26.
//

import SwiftUI
import Combine
import FirebaseFirestore

class FirestoreManager: ObservableObject {
    @Published var projects: [Project] = []
    private let db = Firestore.firestore()

    init() {
        fetchProjects()
    }

    func fetchProjects() {

        db.collection("projects").getDocuments { snapshot, error in

            guard let documents = snapshot?.documents else {
                print("No documents found")
                return
            }

            self.projects = documents.compactMap { document in

                let data = document.data()

                return Project(
                    title: data["title"] as? String ?? "",
                    category: data["category"] as? String ?? "",
                    difficulty: data["difficulty"] as? String ?? "",
                    description: data["description"] as? String ?? "",
                    youtubeURL: data["youtubeURL"] as? String ?? ""
                )

            }

        }

    }

}


/*import SwiftUI
import Combine
import FirebaseFirestore

class FirestoreManager: ObservableObject {

    @Published var projects: [Project] = []

    private let db = Firestore.firestore()

    init() {
        fetchProjects()
    }

    func fetchProjects() {

        print("FIRESTORE: Starting fetch from projects collection")

        db.collection("projects").getDocuments { [weak self] snapshot, error in

            if let error = error {
                print("FIRESTORE ERROR: \(error.localizedDescription)")
                return
            }

            guard let documents = snapshot?.documents else {
                print("FIRESTORE ERROR: No snapshot was returned")
                return
            }

            print("FIRESTORE: Found \(documents.count) document(s)")

            let loadedProjects = documents.compactMap { document -> Project? in

                let data = document.data()

                print("FIRESTORE: Document ID: \(document.documentID)")
                print("FIRESTORE: Fields: \(data.keys.sorted())")

                guard let title = data["title"] as? String,
                      !title.isEmpty else {

                    print("FIRESTORE ERROR: Document is missing a valid title")
                    return nil
                }

                return Project(
                    title: title,
                    category: data["category"] as? String ?? "",
                    difficulty: data["difficulty"] as? String ?? "",
                    description: data["description"] as? String ?? "",
                    youtubeURL: data["youtubeURL"] as? String ?? ""
                )
            }

            DispatchQueue.main.async {
                self?.projects = loadedProjects

                print("FIRESTORE: Successfully loaded \(loadedProjects.count) project(s)")
            }
        }
    }
}*/

