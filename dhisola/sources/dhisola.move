/*
/// Module: dhisola
module dhisola::dhisola;
*/

module my_first_project::school {
    // Import standard libraries and Sui framework tools
    use std::string::String;
    use sui::object::{Self, UID, ID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use sui::event;

    // ==========================================
    // 1. STRUCT WITH KEY ABILITY
    // ==========================================
    // This is our main Sui Object representing an enrolled student.
    public struct Student has key, store {
        id: UID,
        name: String,
        major: String,
        credits_earned: u64,
    }

    // ==========================================
    // 3. EVENT DEFINITION
    // ==========================================
    // Event emitted whenever a student completes a course and earns credits.
    public struct CreditsAwarded has copy, drop {
        student_id: ID,
        credits_added: u64,
        total_credits: u64,
    }

    // Function to CREATE the on-chain state (Enrolling the Student)
    public fun enroll_student(student_name: String, major: String, ctx: &mut TxContext) {
        let new_student = Student {
            id: object::new(ctx),
            name: student_name,
            major: major,
            credits_earned: 0, // Starts with 0 credits
        };
        
        // Transfer the newly created Student record to the wallet that enrolled them
        transfer::public_transfer(new_student, tx_context::sender(ctx));
    }

    // ==========================================
    // 2. FUNCTION TO MUTATE ON-CHAIN STATE
    // ==========================================
    // By using '&mut Student', we modify the existing student record.
    public fun award_credits(student: &mut Student, credits: u64) {
        
        // Mutate the on-chain state by adding the new credits to the existing total
        student.credits_earned = student.credits_earned + credits;

        // Emit the event to the blockchain logs so the university frontend can update
        event::emit(CreditsAwarded {
            student_id: object::id(student),
            credits_added: credits,
            total_credits: student.credits_earned,
        });
    }
}

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

