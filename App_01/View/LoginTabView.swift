//
//  LoginTabView.swift
//  App_01
//
//  Created by Nethra Kalaimani on 17/12/26.
//

import SwiftUI
import AXFormFields
import AXUIKit

struct LoginTabView: View {

    @State private var firstName = FFTextFieldState()
    @State private var lastName = FFTextFieldState()
    @State private var email = FFEmailFieldState()

    var body: some View {
//        Form {
            Section {
                firstNameField
                    .formFieldsStyle(.classic)
                lastNameField
                    .formFieldsStyle(.classic)
                emailField
                    .formFieldsStyle(.modern)
            }
            //            .formFieldsStyle(.modern)
            
            Section {
                Button("Login", action: login)
                    .frame(maxWidth: .infinity)
                    .disabled(!canLogin)
            }
//        }
//        .formFieldsStyle(.modern)
    }

    // First Name
    private var firstNameField: some View {
        FFTextField(
            state: $firstName,
            configuration: FFTextFieldConfiguration(
                common: .init(icon: "person", label: "First Name"),
                properties: .init(
                    showsClearButton: true,
                    placeholder: AXTextData(text: "e.g. Alex"),         // Placeholder when the user hasn't typed anything
                    autocapitalizationType: .words                      // Capitalises Each Word
                ),
                constraints: FFTextFieldConstraints(
                    isRequired: true,                                   // Required
                    minLength: .init(limit: 2, on: .focusLoss),         // Min length - 2
                    maxLength: .init(limit: 20),                        // Max length - 20
                    characterSet: .letters()                            // Letters only
                )
            )
        )
        .required()
        .slot(.errors, when: .focused) {
            FFErrorList(firstName.errors)
        }
    }

    // Last Name
    private var lastNameField: some View {
        FFTextField(
            state: $lastName,
            configuration: FFTextFieldConfiguration(
                common: .init(icon: "person.text.rectangle", label: "Last Name"),
                properties: .init(
                    showsClearButton: false,                                   // no clear button
//                    placeholder: AXTextData(text: "Optional"),               // Placeholder until the user types
                    autocapitalizationType: .words,
                    isAutocorrectionDisabled: true                             // Autocorrection - false turned off
                ),
                constraints: FFTextFieldConstraints(
                    wordRestriction: FFWordRestrictionConstraint(             // Blocked words – "admin" or "test" shows an error
                        words: ["admin", "test"],
                        restrictionType: .notAllowed,
                        trigger: .focusLoss
                    )
                )
            ),
            uiProperties: FFTextFieldUIProperties(
                cursorTint: .appSecondaryText,
                characterCount: FFCharacterCountUIProperties(visibility: .visible)  // shows the character count
            )
        )
        // SLOT
        .slot(.labelAccessory) {
            Text("Optional")
                .font(.caption2)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(.gray.opacity(0.15), in: Capsule())
                .foregroundStyle(.secondary)
        }
        .slot(.fieldAccessory, when: .focused && .filled) {
            Button {
                lastName.value = ""
            } label: {
                Image(systemName: "arrow.counterclockwise.circle.fill")
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
        }
        // .helper – a hint under the field
        .slot(.helper, when: .focused && .empty) {
            Text("Enter your last name")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        // .footer – a success message
        .slot(.footer, when: .unfocused && .filled && .noError) {
            Label("Looks good", systemImage: "checkmark.circle.fill")
                .font(.caption)
                .foregroundStyle(.green)
        }
    }
    
    // Email
    private var emailField: some View {
        FFEmailField(
            state: $email,
            configuration: .init(
                common: .init(icon: "envelope", label: "Email"),
                properties: .init(
                    placeholder: AXTextData(text: "name@example.com"),
                    masker: FFEmailMasker(),                                   // Masking - *
                    defaultDomain: "example.com"                               // default domain - "@example.com"
                ),
                constraints: FFEmailFieldConstraints(
                    domain: .notAllowed("gmail.com", "yahoo.com")              // Blocked domains – "@gmail.com" or "@yahoo.com"
                )
            ),
            uiProperties: FFEmailFieldUIProperties(defaultDomainColor: .orange)     // hint colour for the default domain - orange
        )
        .required()
    }

    // Login
    private var canLogin: Bool {
        !firstName.value.isEmpty && !email.value.isEmpty
            && firstName.isValid && lastName.isValid && email.isValid
    }

    private func login() {
        print("Login: \(firstName.value) \(lastName.value), \(email.value)")
    }
}

#Preview {
    LoginTabView()
}
