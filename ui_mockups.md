# Question Paper Generator App - UI Mockups

## 🎨 Design System

### Color Palette
- **Primary:** #2563EB (Blue)
- **Secondary:** #10B981 (Green) 
- **Accent:** #F59E0B (Amber)
- **Background:** #F8FAFC (Light Gray)
- **Surface:** #FFFFFF (White)
- **Text Primary:** #1F2937 (Dark Gray)
- **Text Secondary:** #6B7280 (Medium Gray)

### Typography
- **Headings:** Inter Bold, 24-32px
- **Body:** Inter Regular, 16px
- **Buttons:** Inter Medium, 16px
- **Captions:** Inter Regular, 14px

### Spacing
- **XS:** 4px, **S:** 8px, **M:** 16px, **L:** 24px, **XL:** 32px, **XXL:** 48px

---

## 📱 User App (Teacher) Screens

### 1. Splash Screen
```
┌─────────────────────────────────┐
│                                 │
│        📚 PaperGen             │
│                                 │
│    [Animated Logo Loading]      │
│                                 │
│    "Creating Perfect Papers"    │
│                                 │
└─────────────────────────────────┘
```

### 2. Login Screen
```
┌─────────────────────────────────┐
│                                 │
│        📱 Login                │
│                                 │
│    ┌─────────────────────┐      │
│    │   📞 Mobile Number  │      │
│    └─────────────────────┘      │
│                                 │
│    ┌─────────────────────┐      │
│    │   🔐 Enter OTP     │      │
│    └─────────────────────┘      │
│                                 │
│    [Resend OTP] [Login]        │
│                                 │
│    "Get OTP via SMS"           │
│                                 │
└─────────────────────────────────┘
```

### 3. Dashboard
```
┌─────────────────────────────────┐
│ 👤 Profile    🔔 Notifications │
│                                 │
│    🏠 Dashboard                 │
│                                 │
│ ┌─────────┐ ┌─────────┐        │
│ │ 📝 New  │ │ 📊 Quick│        │
│ │ Paper   │ │ Access  │        │
│ └─────────┘ └─────────┘        │
│                                 │
│ ┌─────────┐ ┌─────────┐        │
│ │ 📈 Trend│ │ 📚 Recent│        │
│ │ Questions│ │ Papers  │        │
│ └─────────┘ └─────────┘        │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🔥 Trending Questions      │  │
│ │ • MCQ: Math Chapter 5      │  │
│ │ • Short: Science Unit 3    │  │
│ │ • Long: English Chapter 2  │  │
│ └─────────────────────────────┘  │
│                                 │
│ [🏠] [📝] [📚] [👤] [💬]      │
└─────────────────────────────────┘
```

### 4. Paper Generation Flow

#### 4.1 Select Categories
```
┌─────────────────────────────────┐
│ ← Back    📝 Create Paper      │
│                                 │
│    Select Categories            │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🎓 Class: 10th Standard    │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📚 Medium: English Medium  │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📖 Subject: Mathematics    │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📑 Chapters: [Multi-select] │  │
│ │ ☑ Chapter 1: Numbers       │  │
│ │ ☑ Chapter 2: Algebra       │  │
│ │ ☐ Chapter 3: Geometry      │  │
│ └─────────────────────────────┘  │
│                                 │
│    [Continue →]                 │
└─────────────────────────────────┘
```

#### 4.2 Question Pool View
```
┌─────────────────────────────────┐
│ ← Back    📝 Paper Builder     │
│                                 │
│ 🔍 Search Questions...         │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📊 MCQ Questions (15)      │  │
│ │ ┌─────────────────────────┐ │  │
│ │ │ Q1. What is 2+2?       │ │  │
│ │ │ A) 3 B) 4 C) 5 D) 6   │ │  │
│ │ │ [Add] [Preview] [⭐]   │ │  │
│ │ └─────────────────────────┘ │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ ✏️ Fill in Blanks (8)      │  │
│ │ ┌─────────────────────────┐ │  │
│ │ │ Q2. The capital of ___  │ │  │
│ │ │ is Delhi.               │ │  │
│ │ │ [Add] [Preview] [⭐]   │ │  │
│ │ └─────────────────────────┘ │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📝 Short Answer (12)       │  │
│ │ ┌─────────────────────────┐ │  │
│ │ │ Q3. Explain Newton's    │ │  │
│ │ │ first law.              │ │  │
│ │ │ [Add] [Preview] [⭐]   │ │  │
│ │ └─────────────────────────┘ │  │
│ └─────────────────────────────┘  │
│                                 │
│    [Build Paper →]              │
└─────────────────────────────────┘
```

#### 4.3 Paper Builder
```
┌─────────────────────────────────┐
│ ← Back    📄 Paper Preview     │
│                                 │
│ 📝 Paper Builder               │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📋 Selected Questions (8)   │  │
│ │                             │  │
│ │ 1. MCQ: What is 2+2?       │  │
│ │    [Edit] [Remove] [↑] [↓] │  │
│ │                             │  │
│ │ 2. Fill: The capital of ___ │  │
│ │    [Edit] [Remove] [↑] [↓] │  │
│ │                             │  │
│ │ 3. Short: Explain Newton's  │  │
│ │    [Edit] [Remove] [↑] [↓] │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ ⚙️ Paper Settings           │  │
│ │ • Title: Unit Test 1       │  │
│ │ • Type: Unit Test          │  │
│ │ • Total Marks: 50          │  │
│ │ • Duration: 2 hours        │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Add Custom Question] [Shuffle] │
│                                 │
│    [Preview Paper →]            │
└─────────────────────────────────┘
```

#### 4.4 Paper Preview
```
┌─────────────────────────────────┐
│ ← Back    📥 Download          │
│                                 │
│ 📄 Paper Preview               │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🏫 SCHOOL NAME              │  │
│ │ 📝 UNIT TEST 1              │  │
│ │ 📚 Mathematics - Class 10   │  │
│ │ ⏰ Duration: 2 hours        │  │
│ │ 📊 Total Marks: 50          │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ SECTION A: MCQ (20 marks)  │  │
│ │                             │  │
│ │ 1. What is 2+2? (1 mark)   │  │
│ │    A) 3  B) 4  C) 5  D) 6  │  │
│ │    ████████████████████████ │  │
│ │                             │  │
│ │ 2. The capital of ___ is    │  │
│ │    Delhi. (1 mark)          │  │
│ │    ████████████████████████ │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Edit] [Print Preview] [Download]│
└─────────────────────────────────┘
```

### 5. Question Details & Customization
```
┌─────────────────────────────────┐
│ ← Back    ✏️ Edit Question     │
│                                 │
│ 📝 Question Details            │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ Question Text:              │  │
│ │ "Explain Newton's first law │  │
│ │  of motion with examples."  │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📷 Image: [Small] [Normal] │  │
│ │    [Big] [Large] [Remove]  │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📝 Answer Space:            │  │
│ │ [1 line] [2 lines] [3 lines]│  │
│ │ [Custom: ___ lines]         │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🏷️ Tags: [Important] [New] │  │
│ │    [Previous Exam] [Hard]   │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Save Changes] [Cancel]         │
└─────────────────────────────────┘
```

### 6. History & Recent Papers
```
┌─────────────────────────────────┐
│ ← Back    📚 Paper History     │
│                                 │
│ 🔍 Search Papers...            │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📄 Unit Test 1 - Math      │  │
│ │ 📅 Created: 2 days ago     │  │
│ │ 📊 Questions: 15 | Marks: 50│  │
│ │ [Edit] [Download] [Share]  │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📄 Worksheet 3 - Science   │  │
│ │ 📅 Created: 1 week ago     │  │
│ │ 📊 Questions: 8 | Marks: 25│  │
│ │ [Edit] [Download] [Share]  │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📄 Annual Exam - English   │  │
│ │ 📅 Created: 2 weeks ago    │  │
│ │ 📊 Questions: 25 | Marks: 100│ │
│ │ [Edit] [Download] [Share]  │  │
│ └─────────────────────────────┘  │
│                                 │
│    [Load More...]               │
└─────────────────────────────────┘
```

### 7. Profile & Settings
```
┌─────────────────────────────────┐
│ ← Back    👤 Profile           │
│                                 │
│ 👤 John Doe                    │
│ 📧 john@school.edu             │
│ 📱 +91 98765 43210            │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ ⚙️ Settings                 │  │
│ │ • Default Subject: Math     │  │
│ │ • Default Class: 10th       │  │
│ │ • Paper Type: Unit Test     │  │
│ │ • Image Size: Normal        │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📊 Statistics               │  │
│ │ • Papers Created: 45        │  │
│ │ • Questions Used: 230       │  │
│ │ • Downloads: 67             │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Edit Profile] [Logout]         │
└─────────────────────────────────┘
```

### 8. Contact Admin
```
┌─────────────────────────────────┐
│ ← Back    💬 Contact Admin     │
│                                 │
│ 💬 Chat with Admin             │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📱 Admin: Hello! How can   │  │
│ │    I help you today?        │  │
│ │ 📅 10:30 AM                 │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 👤 You: I need more        │  │
│ │    questions for Chapter 5  │  │
│ │ 📅 10:32 AM                 │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📱 Admin: I'll add more    │  │
│ │    questions by tomorrow.   │  │
│ │ 📅 10:35 AM                 │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 💬 Type your message...    │  │
│ │ [📎] [📷] [Send →]        │  │
│ └─────────────────────────────┘  │
└─────────────────────────────────┘
```

### 9. Report Question
```
┌─────────────────────────────────┐
│ ← Back    ⚠️ Report Question   │
│                                 │
│ ⚠️ Report Issue                │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📝 Question:                │  │
│ │ "What is 2+2?"              │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🚨 Issue Type:              │  │
│ │ ○ Wrong Answer              │  │
│ │ ○ Spelling Error            │  │
│ │ ○ Image Missing             │  │
│ │ ○ Other                     │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📝 Description:             │  │
│ │ "The answer should be 4,    │  │
│ │  not 5 as shown."           │  │
│ └─────────────────────────────┘  │
│                                 │
│ [📷 Add Screenshot] [Submit]   │
└─────────────────────────────────┘
```

---

## 💻 Admin Panel (Web Dashboard)

### 1. Admin Login
```
┌─────────────────────────────────┐
│                                 │
│        🏫 Admin Panel           │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 👤 Username                 │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🔐 Password                 │  │
│ └─────────────────────────────┘  │
│                                 │
│        [Login]                  │
│                                 │
└─────────────────────────────────┘
```

### 2. Admin Dashboard
```
┌─────────────────────────────────┐
│ 🏫 Admin Panel    👤 Admin     │
│                                 │
│ ┌─────────┐ ┌─────────┐ ┌─────┐│
│ │ 📊 Stats│ │ 👥 Users│ │ 📝  ││
│ │ 1,234  │ │ 156     │ │ Ques││
│ │ Papers  │ │ Active  │ │ 2.3k││
│ └─────────┘ └─────────┘ └─────┘│
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📈 Recent Activity          │  │
│ │ • 5 new papers created     │  │
│ │ • 12 questions reported    │  │
│ │ • 3 users registered       │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ ⚠️ Pending Issues (8)       │  │
│ │ • Question #1234 - Wrong   │  │
│ │   answer reported           │  │
│ │ • Question #5678 - Image   │  │
│ │   missing                   │  │
│ └─────────────────────────────┘  │
│                                 │
│ [📝 Questions] [👥 Users] [📊] │
│ [📢 Notify] [⚙️ Settings]     │
└─────────────────────────────────┘
```

### 3. Question Management
```
┌─────────────────────────────────┐
│ ← Back    📝 Question Manager  │
│                                 │
│ 🔍 Search Questions...         │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📊 Filters                  │  │
│ │ Class: [10th ▼] Subject:    │  │
│ │ [Math ▼] Chapter: [All ▼]  │  │
│ │ Type: [All ▼] Status: [All]│  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📝 Questions (2,345)        │  │
│ │                             │  │
│ │ Q#1234: What is 2+2?       │  │
│ │ [Math] [MCQ] [⭐] [Edit]   │  │
│ │ [Delete] [View Stats]       │  │
│ │                             │  │
│ │ Q#1235: Explain Newton's    │  │
│ │ [Physics] [Short] [⭐]     │  │
│ │ [Edit] [Delete] [Stats]    │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Add Question] [Bulk Import]    │
└─────────────────────────────────┘
```

### 4. Add/Edit Question
```
┌─────────────────────────────────┐
│ ← Back    ✏️ Add Question      │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📊 Question Details         │  │
│ │ Class: [10th ▼] Medium:     │  │
│ │ [English ▼] Subject: [Math ▼]│ │
│ │ Chapter: [Chapter 1 ▼]      │  │
│ │ Type: [MCQ ▼]               │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📝 Question Text:           │  │
│ │ "What is 2+2?"              │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📷 Image: [Upload] [Remove]│  │
│ │ Size: [Small ▼]             │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ ✅ Options (for MCQ):       │  │
│ │ A) 3  B) 4  C) 5  D) 6    │  │
│ │ Correct: [B ▼]              │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 🏷️ Tags: [Important] [New] │  │
│ │ [Previous Exam] [Hard]      │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Save] [Save & Add Another]     │
└─────────────────────────────────┘
```

### 5. User Management
```
┌─────────────────────────────────┐
│ ← Back    👥 User Manager      │
│                                 │
│ 🔍 Search Users...             │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 👥 Users (156)              │  │
│ │                             │  │
│ │ 👤 John Doe                 │  │
│ │ 📧 john@school.edu          │  │
│ │ 📱 +91 98765 43210         │  │
│ │ 📊 Papers: 45 | Active: Yes │  │
│ │ [View Details] [Suspend]    │  │
│ │                             │  │
│ │ 👤 Jane Smith               │  │
│ │ 📧 jane@school.edu          │  │
│ │ 📱 +91 98765 43211         │  │
│ │ 📊 Papers: 23 | Active: Yes │  │
│ │ [View Details] [Suspend]    │  │
│ └─────────────────────────────┘  │
│                                 │
│ [Add User] [Export List]        │
└─────────────────────────────────┘
```

### 6. Notification Center
```
┌─────────────────────────────────┐
│ ← Back    📢 Notifications     │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📢 Send Notification        │  │
│ │                             │  │
│ │ To: [All Users ▼]          │  │
│ │ Category: [Math ▼]          │  │
│ │ User: [Specific User ▼]     │  │
│ │                             │  │
│ │ Subject: [New Questions]    │  │
│ │ Message: [Type here...]     │  │
│ │                             │  │
│ │ [Send Now] [Schedule]       │  │
│ └─────────────────────────────┘  │
│                                 │
│ ┌─────────────────────────────┐  │
│ │ 📋 Recent Notifications     │  │
│ │ • New Math questions added  │  │
│ │   (2 hours ago) - 156 users │  │
│ │ • System maintenance notice  │  │
│ │   (1 day ago) - All users   │  │
│ └─────────────────────────────┘  │
└─────────────────────────────────┘
```

---

## 🎨 Animation & Interaction Details

### Micro-interactions
1. **Button Hover:** Scale up 1.05x with shadow
2. **Card Selection:** Border color change + subtle glow
3. **Loading States:** Skeleton screens with shimmer
4. **Success Actions:** Green checkmark with confetti
5. **Error States:** Red shake animation
6. **Page Transitions:** Slide animations (left/right)

### Advanced Animations
1. **Question Pool:** Staggered card animations
2. **Paper Builder:** Drag & drop with visual feedback
3. **Dashboard:** Animated charts and counters
4. **Notifications:** Toast messages with slide-in
5. **Image Upload:** Progress bar with preview
6. **Search:** Real-time filtering with fade effects

### Accessibility Features
- **Large Touch Targets:** Minimum 44px buttons
- **High Contrast:** Dark text on light backgrounds
- **Clear Labels:** Descriptive button text
- **Screen Reader:** Proper semantic markup
- **Keyboard Navigation:** Tab order and shortcuts

---

## 📱 Responsive Design

### Mobile (320px - 768px)
- Single column layout
- Bottom navigation
- Swipe gestures for navigation
- Large touch targets

### Tablet (768px - 1024px)
- Two-column layout where appropriate
- Side navigation
- Enhanced preview capabilities

### Desktop (1024px+)
- Multi-column layouts
- Hover states
- Keyboard shortcuts
- Advanced editing features

---

This comprehensive UI design ensures a modern, intuitive, and highly functional experience for teachers while maintaining the flexibility and power needed for admin management. The design prioritizes clarity, efficiency, and visual appeal while supporting the complex workflows of paper generation and question management.