# Firestore Schema — Nexus App

## Collections

### users/{userId}
```
{
  uid: string,
  name: string,
  email: string,
  avatarUrl: string,
  bio: string,
  oneSignalId: string,       // for push notifications
  createdAt: timestamp
}
```

### posts/{postId}
```
{
  userId: string,
  userName: string,
  userAvatar: string,
  type: 'link' | 'pdf' | 'prompt' | 'image',
  title: string,
  description: string?,
  url: string?,              // for link type
  fileUrl: string?,          // Firebase Storage URL for pdf/image
  commentCount: number,
  createdAt: timestamp
}
```

### posts/{postId}/comments/{commentId}
```
{
  userId: string,
  userName: string,
  userAvatar: string,
  text: string,
  createdAt: timestamp
}
```

### users/{userId}/expenses/{expenseId}
```
{
  userId: string,
  amount: number,
  category: 'food' | 'travel' | 'college' | 'shopping' | 'misc',
  note: string,
  date: timestamp
}
```

### users/{userId}/prompts/{promptId}
```
{
  userId: string,
  title: string,
  content: string,
  tags: string[],
  createdAt: timestamp
}
```

### users/{userId}/bookmarks/{bookmarkId}
```
{
  userId: string,
  title: string,
  url: string,
  description: string?,
  createdAt: timestamp
}
```

## Firebase Storage Structure
```
/posts/{postId}/file     → uploaded PDFs and images for public posts
/users/{userId}/avatar   → profile pictures
```

## Firestore Rules (basic)
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Posts — anyone logged in can read, only owner can write
    match /posts/{postId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth.uid == resource.data.userId;

      // Comments — anyone logged in can read/create
      match /comments/{commentId} {
        allow read: if request.auth != null;
        allow create: if request.auth != null;
        allow delete: if request.auth.uid == resource.data.userId;
      }
    }

    // User private data — only owner
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;

      match /expenses/{expId} {
        allow read, write: if request.auth.uid == userId;
      }
      match /prompts/{promptId} {
        allow read, write: if request.auth.uid == userId;
      }
      match /bookmarks/{bookmarkId} {
        allow read, write: if request.auth.uid == userId;
      }
    }
  }
}
```
