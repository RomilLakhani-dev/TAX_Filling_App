//
//  LoginView.swift
//   TAX Filling App
//
//  Created by Romil on 2025-12-02.
//

import SwiftUI
import CoreData

struct LoginView: View {
    @Environment(\.managedObjectContext) var viewContext
    @EnvironmentObject var session: SessionManager
    
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationStack {
            
            Spacer(minLength: 85)
            
            VStack(spacing: 30) {
                Text("Login")
                    .font(.largeTitle.bold())
                    .padding(.top, 50)
                
                VStack(spacing: 20) {
                    TextField("Email", text: $email)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .textFieldStyle(.roundedBorder)
                    
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)
                    
                    Button(action: login) {
                        Text("Login")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                    }
                    
                    NavigationLink(destination: RegistrationView().environment(\.managedObjectContext, viewContext)) {
                        Text("Register as Customer")
                            .foregroundColor(.blue)
                            .underline()
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
        }
        .navigationBarTitle("Tax Filing Management App")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func login() {
        let request = NSFetchRequest<User>(entityName: "User")
        request.predicate = NSPredicate(format: "email == %@ AND password == %@", email, password)
        
        do {
            let results = try viewContext.fetch(request)
            if let user = results.first {
                session.currentUser = user
            } else {
                errorMessage = "Invalid credentials"
            }
        } catch {
            errorMessage = "Login failed"
        }
    }
}
