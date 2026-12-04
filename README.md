# WEEK-18-TERMINAL-ASSESSMENT (Milestone 3: Final App)  

Project Overview
EditLedger is a Flutter mobile application built specifically for freelance video editors and content creators. It provides an organized, distraction-free dark-mode workspace to manage active client projects, track revision counts, monitor upcoming deadlines, and separate unpaid balances from collected earnings in Philippine Pesos (`₱`).


Key Features
Dashboard (`Home`): Displays real-time Expected Earnings (unpaid balances), Active Projects count, For Revision count, chronological upcoming deadlines, and editing workflow reminders.

Projects & Revisions Tracker (`Projects`): Filterable project list (`All`, `In progress`, `For revision`, `Completed`) showing client name, video format (`TikTok / Reels`, `YouTube Long-form`, `Commercial / Ads`, etc.), deadline, revision counter, and agreed rate.

Project Details & Revision Controls: Tapping any project opens a dedicated detail view to update production status, increment/decrement revision counts, toggle payment status, review client notes, or delete the project.

Add Project Form (`Add project`): Clean Material 3 input form with `TextFormField` validation, numeric rate checks, interactive `DatePicker` for deadlines, and client notes counter.

Earnings Summary (`Earnings`): Breaks down To Collect vs. Paid income and lets users toggle payment status per client with instant state updates across the app.

Error Handling & User Feedback: Prevents empty or invalid form entries, triggers confirmation `AlertDialog` prompts before deleting projects, and displays floating `SnackBar` notifications for every action.

Project Folder Structure

├── lib/
│   ├── main.dart                           
│   ├── models/
│   │   └── video_project.dart              
│   ├── utils/
│   │   └── formatters.dart                  
│   ├── widgets/
│   │   └── edit_ledger_header.dart          
│   └── screens/
│       ├── main_navigation_screen.dart       
│       ├── home_screen.dart                  
│       ├── projects_screen.dart              
│       ├── add_project_screen.dart        
│       ├── earnings_screen.dart              
│       └── project_details_screen.dart      
├── pubspec.yaml
└── README.md
