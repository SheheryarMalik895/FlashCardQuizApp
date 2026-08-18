import 'package:flutter/material.dart';
import '../models/category_summary_model.dart';
import '../models/flashcard_model.dart';

class PredefinedFlashcardsData {
  static const String catAi = 'AI';
  static const String catWebDev = 'Web Dev';
  static const String catAlgorithms = 'Algorithms';
  static const String catProgramming = 'Programming';
  static const String catDatabase = 'Database';
  static const String catDart = 'Dart';
  static const String catGeneral = 'General';

  static final List<CategorySummaryModel> predefinedCategories = [
    const CategorySummaryModel(
      id: 'ai',
      name: catAi,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFF8B5CF6), // Vibrant Violet
      icon: Icons.psychology_rounded,
    ),
    const CategorySummaryModel(
      id: 'web_dev',
      name: catWebDev,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFF06B6D4), // Cyan
      icon: Icons.language_rounded,
    ),
    const CategorySummaryModel(
      id: 'algorithms',
      name: catAlgorithms,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFFF59E0B), // Amber
      icon: Icons.account_tree_rounded,
    ),
    const CategorySummaryModel(
      id: 'programming',
      name: catProgramming,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFF10B981), // Emerald Green
      icon: Icons.code_rounded,
    ),
    const CategorySummaryModel(
      id: 'database',
      name: catDatabase,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFF3B82F6), // Blue
      icon: Icons.storage_rounded,
    ),
    const CategorySummaryModel(
      id: 'dart',
      name: catDart,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFF0284C7), // Dart Blue
      icon: Icons.flutter_dash_rounded,
    ),
    const CategorySummaryModel(
      id: 'general',
      name: catGeneral,
      cardCount: 5,
      masteredCount: 0,
      color: Color(0xFFEC4899), // Pink
      icon: Icons.school_rounded,
    ),
  ];

  static List<FlashcardModel> get allPredefinedCards {
    final now = DateTime.now();
    return [
      // ================= AI Flashcards =================
      FlashcardModel(
        id: 'pre_ai_1',
        question: 'What is the key difference between Supervised and Unsupervised Learning?',
        answer: 'Supervised Learning uses labeled input-output pairs to train predictive models (classification/regression). Unsupervised Learning discovers hidden patterns, clustering, and structures within unlabeled data.',
        categoryId: 'ai',
        categoryName: catAi,
        topic: 'Machine Learning',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_ai_2',
        question: 'Why are Activation Functions (like ReLU, Sigmoid) needed in Neural Networks?',
        answer: 'They introduce non-linear transformations to neurons. Without non-linear activation functions, a multi-layer neural network behaves just like a simple single-layer linear regression model.',
        categoryId: 'ai',
        categoryName: catAi,
        topic: 'Neural Networks',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_ai_3',
        question: 'What is Overfitting in Machine Learning and how is it mitigated?',
        answer: 'Overfitting occurs when a model memorizes noise in the training data, degrading real-world generalization. It is mitigated using Dropout, L1/L2 Regularization, Cross-Validation, and data augmentation.',
        categoryId: 'ai',
        categoryName: catAi,
        topic: 'Machine Learning',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_ai_4',
        question: 'How does the Transformer Architecture differ from RNNs in NLP?',
        answer: 'Transformers process entire token sequences concurrently using Multi-Head Self-Attention mechanisms, removing sequential recurrence bottlenecks and capturing long-distance semantic dependencies effectively.',
        categoryId: 'ai',
        categoryName: catAi,
        topic: 'NLP & LLMs',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_ai_5',
        question: 'What is Prompt Engineering in Large Language Models (LLMs)?',
        answer: 'The practice of designing, structuring, and optimizing textual instructions (system prompts, few-shot examples, constraints) to guide LLMs toward accurate and consistent outputs.',
        categoryId: 'ai',
        categoryName: catAi,
        topic: 'NLP & LLMs',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),

      // ================= Web Dev Flashcards =================
      FlashcardModel(
        id: 'pre_web_1',
        question: 'What is the primary difference between CSS Flexbox and CSS Grid?',
        answer: 'CSS Flexbox is designed for one-dimensional layouts (working along either a row OR a column), whereas CSS Grid is a two-dimensional layout system (handling rows AND columns simultaneously).',
        categoryId: 'web_dev',
        categoryName: catWebDev,
        topic: 'HTML & CSS',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_web_2',
        question: 'What is the Virtual DOM and why do modern frameworks use it?',
        answer: 'The Virtual DOM is an in-memory lightweight representation of the real DOM tree. When UI state updates, diffing algorithms identify the exact minimal changes to reconcile and update the real browser DOM efficiently.',
        categoryId: 'web_dev',
        categoryName: catWebDev,
        topic: 'Frontend Frameworks',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_web_3',
        question: 'What is the difference between REST and GraphQL APIs?',
        answer: 'REST provides multiple fixed endpoints returning predefined payload structures (often leading to over/under-fetching). GraphQL uses a single endpoint allowing clients to query exact fields in a single round-trip.',
        categoryId: 'web_dev',
        categoryName: catWebDev,
        topic: 'REST & GraphQL',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_web_4',
        question: 'What are CORS (Cross-Origin Resource Sharing) headers?',
        answer: 'CORS is a browser security mechanism using HTTP headers (e.g. Access-Control-Allow-Origin) to control whether a web application from one origin can access resources from a different origin server.',
        categoryId: 'web_dev',
        categoryName: catWebDev,
        topic: 'Web Security',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_web_5',
        question: 'Compare localStorage, sessionStorage, and Cookies.',
        answer: 'localStorage persists until explicitly cleared across sessions; sessionStorage is cleared when the tab closes; Cookies are smaller (≤4KB), support expiration timers, and are automatically transmitted with HTTP headers.',
        categoryId: 'web_dev',
        categoryName: catWebDev,
        topic: 'Browser Storage',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),

      // ================= Algorithms Flashcards =================
      FlashcardModel(
        id: 'pre_algo_1',
        question: 'What is the time complexity of Binary Search and what condition must be met?',
        answer: 'Binary Search has O(log n) time complexity and O(1) auxiliary space complexity. The mandatory prerequisite is that the input collection must already be sorted.',
        categoryId: 'algorithms',
        categoryName: catAlgorithms,
        topic: 'Searching',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_algo_2',
        question: 'How do Breadth-First Search (BFS) and Depth-First Search (DFS) differ in traversal?',
        answer: 'BFS explores graph/tree nodes level-by-level using a Queue (FIFO data structure). DFS explores along a branch as deep as possible before backtracking, using recursion or a Stack (LIFO).',
        categoryId: 'algorithms',
        categoryName: catAlgorithms,
        topic: 'Graph Algorithms',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_algo_3',
        question: 'What is Dynamic Programming and what two key properties must a problem have?',
        answer: 'Dynamic Programming solves complex problems by storing solutions to subproblems (memoization/tabulation). It requires: 1) Overlapping Subproblems and 2) Optimal Substructure.',
        categoryId: 'algorithms',
        categoryName: catAlgorithms,
        topic: 'Dynamic Programming',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_algo_4',
        question: 'What is the average vs worst-case time complexity of QuickSort?',
        answer: 'Average time complexity is O(n log n). Worst-case is O(n²), which happens when unbalanced pivots are repeatedly selected (e.g. sorted array with first element as pivot).',
        categoryId: 'algorithms',
        categoryName: catAlgorithms,
        topic: 'Sorting',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_algo_5',
        question: 'What does Big O notation describe in computer science?',
        answer: 'Big O notation mathematically describes the worst-case asymptotic upper bound of an algorithm\'s runtime or memory consumption growth relative to the input size (n).',
        categoryId: 'algorithms',
        categoryName: catAlgorithms,
        topic: 'Complexity Analysis',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),

      // ================= Programming Flashcards =================
      FlashcardModel(
        id: 'pre_prog_1',
        question: 'What are the 4 fundamental pillars of Object-Oriented Programming (OOP)?',
        answer: '1) Encapsulation (bundling data & methods, restricting direct access)\n2) Abstraction (hiding implementation complexity)\n3) Inheritance (reusing parent class logic)\n4) Polymorphism (overriding/overloading behaviors across types).',
        categoryId: 'programming',
        categoryName: catProgramming,
        topic: 'OOP Concepts',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_prog_2',
        question: 'What is the concept of "Composition over Inheritance"?',
        answer: 'Designing classes to achieve polymorphic behavior and code reuse by combining distinct objects ("has-a" relationship) rather than inheriting from base classes ("is-a" relationship), creating looser coupling.',
        categoryId: 'programming',
        categoryName: catProgramming,
        topic: 'Design Principles',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_prog_3',
        question: 'What is Garbage Collection (GC) in modern runtime environments?',
        answer: 'An automated memory management routine that tracks object references on the heap and reclaims memory allocated to objects that are unreachable from active program roots.',
        categoryId: 'programming',
        categoryName: catProgramming,
        topic: 'Memory Management',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_prog_4',
        question: 'What is the difference between Synchronous and Asynchronous programming?',
        answer: 'Synchronous execution blocks subsequent code until the current task completes. Asynchronous execution allows IO-heavy or long operations to run in the background without freezing the execution thread.',
        categoryId: 'programming',
        categoryName: catProgramming,
        topic: 'Async Programming',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_prog_5',
        question: 'What is the Singleton Design Pattern and when should it be used?',
        answer: 'A creational pattern guaranteeing a class has only one instance while providing a global access point to that instance (e.g. database connections, logging services, app config).',
        categoryId: 'programming',
        categoryName: catProgramming,
        topic: 'Design Patterns',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),

      // ================= Database Flashcards =================
      FlashcardModel(
        id: 'pre_db_1',
        question: 'What is the difference between Relational (SQL) and Non-Relational (NoSQL) databases?',
        answer: 'SQL databases are structured, table-based with predefined schemas and strong ACID guarantees (e.g. PostgreSQL). NoSQL databases provide flexible schema models (documents, key-value, graph) and high horizontal scalability (e.g. MongoDB, Firestore).',
        categoryId: 'database',
        categoryName: catDatabase,
        topic: 'SQL vs NoSQL',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_db_2',
        question: 'What are the ACID properties in database transactions?',
        answer: 'Atomicity (all operations succeed or all roll back), Consistency (valid state transitions), Isolation (concurrent transactions don\'t conflict), and Durability (committed changes persist across failures).',
        categoryId: 'database',
        categoryName: catDatabase,
        topic: 'Transactions & ACID',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_db_3',
        question: 'How does a Database Index speed up SELECT queries and what is its trade-off?',
        answer: 'An index creates an auxiliary search tree (e.g. B-Tree) on specified columns, avoiding full table scans. The trade-off is slower INSERT/UPDATE/DELETE operations and increased disk space.',
        categoryId: 'database',
        categoryName: catDatabase,
        topic: 'Indexing & Performance',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_db_4',
        question: 'What is the difference between an INNER JOIN and a LEFT JOIN?',
        answer: 'INNER JOIN returns only rows where matching keys exist in both tables. LEFT JOIN returns all rows from the left table, plus matched rows from the right table (filling NULL if unmatched).',
        categoryId: 'database',
        categoryName: catDatabase,
        topic: 'SQL Queries & Joins',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_db_5',
        question: 'What is Database Normalization (1NF, 2NF, 3NF)?',
        answer: 'The process of structuring relational schema tables to eliminate redundant data, prevent insert/update/delete anomalies, and enforce referential data integrity.',
        categoryId: 'database',
        categoryName: catDatabase,
        topic: 'Schema Normalization',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),

      // ================= Dart Flashcards =================
      FlashcardModel(
        id: 'pre_dart_1',
        question: 'What is Sound Null Safety in Dart?',
        answer: 'A guarantee that types are non-nullable by default unless explicitly declared with a "?" suffix. It enables the compiler to optimize code and eliminates null dereference errors at runtime.',
        categoryId: 'dart',
        categoryName: catDart,
        topic: 'Null Safety',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_dart_2',
        question: 'What is the difference between Future and Stream in Dart?',
        answer: 'A Future represents a single asynchronous value or error computed once. A Stream provides an asynchronous sequence of multiple data events over time.',
        categoryId: 'dart',
        categoryName: catDart,
        topic: 'Async & Streams',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_dart_3',
        question: 'What is the difference between "final" and "const" in Dart?',
        answer: '"final" variables can only be assigned once and are initialized at runtime. "const" variables are immutable compile-time constants whose values must be known at compile time.',
        categoryId: 'dart',
        categoryName: catDart,
        topic: 'Variables & Constants',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_dart_4',
        question: 'What are Mixins in Dart and how are they declared?',
        answer: 'Mixins allow sharing and reusing code across multiple class hierarchies without inheritance. They are defined using the "mixin" keyword and applied using the "with" clause.',
        categoryId: 'dart',
        categoryName: catDart,
        topic: 'Mixins & Classes',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_dart_5',
        question: 'How do Isolates in Dart enable true multi-core parallel execution?',
        answer: 'Dart is single-threaded per Isolate with its own Event Loop and private memory heap. To execute heavy CPU work concurrently, Dart spawns separate Isolates that communicate only through message passing (Ports).',
        categoryId: 'dart',
        categoryName: catDart,
        topic: 'Isolates & Concurrency',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),

      // ================= General Flashcards =================
      FlashcardModel(
        id: 'pre_gen_1',
        question: 'What is the difference between Git Merge and Git Rebase?',
        answer: 'Git Merge preserves branch history with a merge commit joining histories. Git Rebase moves or reapplies commits on top of another base branch, creating a clean linear history.',
        categoryId: 'general',
        categoryName: catGeneral,
        topic: 'Git & Version Control',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_gen_2',
        question: 'What is CI/CD in modern software engineering pipelines?',
        answer: 'Continuous Integration (automatically building and testing code on each push) and Continuous Delivery/Deployment (automatically releasing tested builds to staging or production).',
        categoryId: 'general',
        categoryName: catGeneral,
        topic: 'CI/CD & DevOps',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_gen_3',
        question: 'What is the difference between Authentication (AuthN) and Authorization (AuthZ)?',
        answer: 'Authentication verifies identity ("Who are you?"), e.g. entering passwords or biometric tokens. Authorization verifies permissions ("What are you allowed to do/access?"), e.g. admin role access.',
        categoryId: 'general',
        categoryName: catGeneral,
        topic: 'AuthN vs AuthZ',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_gen_4',
        question: 'Why is HTTPS secure compared to plain HTTP?',
        answer: 'HTTPS encrypts data in transit using TLS (Transport Layer Security), ensuring confidentiality, data integrity against tampering, and server identity authentication using digital certificates.',
        categoryId: 'general',
        categoryName: catGeneral,
        topic: 'Networking & Security',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
      FlashcardModel(
        id: 'pre_gen_5',
        question: 'What is the MVC (Model-View-Controller) architectural pattern?',
        answer: 'An architectural pattern that separates an application into Model (data & business logic), View (user interface presentation), and Controller (handles user input and coordinates Model & View).',
        categoryId: 'general',
        categoryName: catGeneral,
        topic: 'Architecture Patterns',
        isFavorite: false,
        difficulty: 'medium',
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }

  static List<String> getSuggestedTopicsForCategory(String categoryName) {
    switch (categoryName.toLowerCase().trim()) {
      case 'ai':
        return [
          'Machine Learning',
          'Deep Learning',
          'Neural Networks',
          'NLP & LLMs',
          'Computer Vision',
          'Prompt Engineering',
        ];
      case 'web dev':
      case 'web development':
      case 'web':
        return [
          'HTML & CSS',
          'JavaScript',
          'Frontend Frameworks',
          'REST & GraphQL',
          'Web Security',
          'Browser Storage',
        ];
      case 'algorithms':
      case 'algorithm':
        return [
          'Searching',
          'Graph Algorithms',
          'Dynamic Programming',
          'Sorting',
          'Complexity Analysis',
          'Data Structures',
        ];
      case 'programming':
      case 'coding':
        return [
          'OOP Concepts',
          'Design Principles',
          'Design Patterns',
          'Memory Management',
          'Async Programming',
          'Clean Code',
        ];
      case 'database':
      case 'db':
        return [
          'SQL vs NoSQL',
          'Transactions & ACID',
          'Indexing & Performance',
          'SQL Queries & Joins',
          'Schema Normalization',
        ];
      case 'dart':
      case 'flutter':
        return [
          'Null Safety',
          'Async & Streams',
          'Variables & Constants',
          'Mixins & Classes',
          'Isolates & Concurrency',
          'Flutter Widgets',
        ];
      case 'general':
      default:
        return [
          'Git & Version Control',
          'CI/CD & DevOps',
          'AuthN vs AuthZ',
          'Networking & Security',
          'Architecture Patterns',
        ];
    }
  }

  static IconData getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase().trim()) {
      case 'ai':
        return Icons.psychology_rounded;
      case 'web dev':
      case 'web development':
      case 'web':
        return Icons.language_rounded;
      case 'algorithms':
      case 'algorithm':
        return Icons.account_tree_rounded;
      case 'programming':
      case 'coding':
        return Icons.code_rounded;
      case 'database':
      case 'db':
        return Icons.storage_rounded;
      case 'dart':
      case 'flutter':
        return Icons.flutter_dash_rounded;
      case 'general':
      default:
        return Icons.school_rounded;
    }
  }

  static Color getCategoryColor(String categoryName) {
    switch (categoryName.toLowerCase().trim()) {
      case 'ai':
        return const Color(0xFF8B5CF6);
      case 'web dev':
      case 'web development':
      case 'web':
        return const Color(0xFF06B6D4);
      case 'algorithms':
      case 'algorithm':
        return const Color(0xFFF59E0B);
      case 'programming':
      case 'coding':
        return const Color(0xFF10B981);
      case 'database':
      case 'db':
        return const Color(0xFF3B82F6);
      case 'dart':
      case 'flutter':
        return const Color(0xFF0284C7);
      case 'general':
      default:
        return const Color(0xFFEC4899);
    }
  }

  static List<QuestionSuggestion> getSuggestedQuestionsForTopic(
    String topic, {
    String? category,
  }) {
    final t = topic.trim().toLowerCase();
    if (t.isEmpty) return const [];

    // Check specific topic suggestions
    final List<QuestionSuggestion> list = _topicQuestionsMap[t] ?? [];
    if (list.isNotEmpty) return list;

    // Fuzzy / Partial match against topic map keys
    for (final entry in _topicQuestionsMap.entries) {
      if (t.contains(entry.key) || entry.key.contains(t)) {
        return entry.value;
      }
    }

    // Fallback: search in predefined cards by topic or category
    final matchingCards = allPredefinedCards.where((card) {
      final cardTopic = card.topic.toLowerCase();
      final cardCat = card.categoryName.toLowerCase();
      return cardTopic.contains(t) ||
          t.contains(cardTopic) ||
          (category != null && cardCat == category.toLowerCase());
    }).toList();

    return matchingCards.map((c) {
      return QuestionSuggestion(
        question: c.question,
        answer: c.answer,
        difficulty: c.difficulty,
        topic: c.topic,
      );
    }).toList();
  }

  static final Map<String, List<QuestionSuggestion>> _topicQuestionsMap = {
    // ===== AI Topics =====
    'machine learning': [
      const QuestionSuggestion(
        question: 'What is the key difference between Supervised and Unsupervised Learning?',
        answer: 'Supervised Learning uses labeled input-output pairs to train predictive models (classification/regression). Unsupervised Learning discovers hidden patterns, clustering, and structures within unlabeled data.',
        difficulty: 'easy',
        topic: 'Machine Learning',
      ),
      const QuestionSuggestion(
        question: 'What is Overfitting in Machine Learning and how can it be avoided?',
        answer: 'Overfitting occurs when a model learns noise and details from training data rather than generalizing. Avoided using cross-validation, regularization (L1/L2), pruning, dropout, and adding more training data.',
        difficulty: 'medium',
        topic: 'Machine Learning',
      ),
      const QuestionSuggestion(
        question: 'Explain the Bias-Variance Tradeoff.',
        answer: 'Bias is error from erroneous assumptions (underfitting). Variance is sensitivity to fluctuations in training data (overfitting). Optimal models balance both to minimize overall prediction error.',
        difficulty: 'hard',
        topic: 'Machine Learning',
      ),
    ],
    'deep learning': [
      const QuestionSuggestion(
        question: 'What is Backpropagation in Deep Learning?',
        answer: 'The algorithm that calculates gradients of the loss function with respect to each weight using the mathematical chain rule, allowing optimizers (like Adam or SGD) to update network weights iteratively.',
        difficulty: 'medium',
        topic: 'Deep Learning',
      ),
      const QuestionSuggestion(
        question: 'What is the Vanishing Gradient problem and how is it resolved?',
        answer: 'In deep networks, gradients shrink exponentially as they propagate backward through layers. Resolved using ReLU activation functions, residual connections (ResNet), and Batch Normalization.',
        difficulty: 'hard',
        topic: 'Deep Learning',
      ),
    ],
    'neural networks': [
      const QuestionSuggestion(
        question: 'Why are non-linear Activation Functions (e.g. ReLU, Sigmoid) required in Neural Networks?',
        answer: 'They introduce non-linearity into individual neurons. Without non-linear activation functions, stacking multiple neural network layers collapses mathematically into a single linear regression transformation.',
        difficulty: 'medium',
        topic: 'Neural Networks',
      ),
      const QuestionSuggestion(
        question: 'What is the role of Loss Function vs Optimizer in Neural Networks?',
        answer: 'The Loss Function quantifies the error between model predictions and true targets. The Optimizer calculates weight adjustments to minimize that loss value.',
        difficulty: 'medium',
        topic: 'Neural Networks',
      ),
    ],
    'nlp & llms': [
      const QuestionSuggestion(
        question: 'What is the Self-Attention Mechanism in Transformer architectures?',
        answer: 'It calculates dynamic attention weights between every pair of words in a sequence simultaneously, allowing the model to capture deep semantic dependencies regardless of distance.',
        difficulty: 'medium',
        topic: 'NLP & LLMs',
      ),
      const QuestionSuggestion(
        question: 'What is the difference between Tokenization and Word Embeddings?',
        answer: 'Tokenization splits raw text into discrete tokens (words/subwords). Word Embeddings map those token IDs to dense numerical vectors capturing geometric and semantic relationships.',
        difficulty: 'easy',
        topic: 'NLP & LLMs',
      ),
    ],
    'computer vision': [
      const QuestionSuggestion(
        question: 'Why are Convolutional Layers (CNNs) preferred over Dense Layers for images?',
        answer: 'CNNs preserve 2D spatial relationships using shared kernels across local receptive fields, dramatically reducing parameter count while detecting edges, textures, and hierarchical visual features.',
        difficulty: 'medium',
        topic: 'Computer Vision',
      ),
      const QuestionSuggestion(
        question: 'What is Data Augmentation in Computer Vision?',
        answer: 'Applying random transformations (crops, rotations, flips, color jitter) to training images to increase dataset diversity and improve model generalization.',
        difficulty: 'easy',
        topic: 'Computer Vision',
      ),
    ],
    'prompt engineering': [
      const QuestionSuggestion(
        question: 'What is Few-Shot Prompting compared to Zero-Shot Prompting?',
        answer: 'Zero-shot gives the model a direct instruction with no demonstration examples. Few-shot provides 2-5 clear example input-output pairs inside the prompt to guide formatting and reasoning.',
        difficulty: 'easy',
        topic: 'Prompt Engineering',
      ),
      const QuestionSuggestion(
        question: 'What is Chain-of-Thought (CoT) Prompting?',
        answer: 'Prompting the LLM to write out intermediate reasoning steps before giving the final answer, which drastically reduces reasoning errors in multi-step problems.',
        difficulty: 'medium',
        topic: 'Prompt Engineering',
      ),
    ],

    // ===== Web Dev Topics =====
    'html & css': [
      const QuestionSuggestion(
        question: 'What is the primary difference between CSS Grid and CSS Flexbox?',
        answer: 'Flexbox is 1-dimensional (arranges items in either a row OR a column). CSS Grid is 2-dimensional (controls both rows AND columns simultaneously in a grid layout).',
        difficulty: 'easy',
        topic: 'HTML & CSS',
      ),
      const QuestionSuggestion(
        question: 'How is CSS Specificity calculated when selectors collide?',
        answer: 'Calculated in hierarchy: Inline styles (1000) > ID selectors (100) > Classes/attributes/pseudo-classes (10) > Elements/pseudo-elements (1). Higher score takes precedence.',
        difficulty: 'medium',
        topic: 'HTML & CSS',
      ),
    ],
    'javascript': [
      const QuestionSuggestion(
        question: 'What is the JavaScript Event Loop and how does it manage asynchronous execution?',
        answer: 'A mechanism that continuously monitors the Call Stack and task queues. When the Call Stack empties, it drains the Microtask queue (Promises) first, then pulls the next Macrotask (setTimeout/events).',
        difficulty: 'medium',
        topic: 'JavaScript',
      ),
      const QuestionSuggestion(
        question: 'What is the difference between == and === in JavaScript?',
        answer: '== performs type coercion before comparison. === (strict equality) checks both type and value without automatic type conversion.',
        difficulty: 'easy',
        topic: 'JavaScript',
      ),
    ],
    'frontend frameworks': [
      const QuestionSuggestion(
        question: 'What is the Virtual DOM and how does reconciliation work?',
        answer: 'An in-memory lightweight representation of the real DOM. When state changes, the framework diffs the new Virtual DOM tree against the old one and batches only the minimum necessary real DOM updates.',
        difficulty: 'medium',
        topic: 'Frontend Frameworks',
      ),
      const QuestionSuggestion(
        question: 'What are the 3 main phases of Component Lifecycle?',
        answer: '1) Mounting (component creation and initial render), 2) Updating (re-rendering due to state or props changes), 3) Unmounting (destruction and resource cleanup).',
        difficulty: 'easy',
        topic: 'Frontend Frameworks',
      ),
    ],
    'rest & graphql': [
      const QuestionSuggestion(
        question: 'What is the difference between REST and GraphQL APIs?',
        answer: 'REST exposes multiple fixed endpoints returning fixed data payloads (causing over/under-fetching). GraphQL exposes a single flexible endpoint where clients request exactly the fields they need.',
        difficulty: 'medium',
        topic: 'REST & GraphQL',
      ),
      const QuestionSuggestion(
        question: 'What is Idempotence in HTTP methods?',
        answer: 'An HTTP method is idempotent if executing it multiple times produces the exact same server state as executing it once (e.g. GET, PUT, DELETE are idempotent; POST is not).',
        difficulty: 'medium',
        topic: 'REST & GraphQL',
      ),
    ],
    'web security': [
      const QuestionSuggestion(
        question: 'What is Cross-Site Scripting (XSS) and how is it prevented?',
        answer: 'An attack where malicious JavaScript is injected into trusted web applications. Prevented by HTML escaping user input, implementing Content Security Policy (CSP), and using HttpOnly cookies.',
        difficulty: 'hard',
        topic: 'Web Security',
      ),
      const QuestionSuggestion(
        question: 'What is Cross-Site Request Forgery (CSRF)?',
        answer: 'An exploit where an unauthorized command is transmitted from a user that the web application trusts. Defended using CSRF Anti-Forgery Tokens and SameSite cookie attributes.',
        difficulty: 'medium',
        topic: 'Web Security',
      ),
    ],
    'browser storage': [
      const QuestionSuggestion(
        question: 'Compare LocalStorage, SessionStorage, and Cookies in browsers.',
        answer: 'LocalStorage persists indefinitely (~5MB). SessionStorage persists only while the browser tab is open (~5MB). Cookies store small strings (~4KB) and are sent with HTTP headers to the server.',
        difficulty: 'easy',
        topic: 'Browser Storage',
      ),
    ],

    // ===== Algorithms Topics =====
    'searching': [
      const QuestionSuggestion(
        question: 'Why does Binary Search require a sorted array and what is its time complexity?',
        answer: 'It compares the target with the middle element and halves the remaining search range on every iteration, achieving O(log n) time complexity. It fails if elements are unsorted.',
        difficulty: 'easy',
        topic: 'Searching',
      ),
      const QuestionSuggestion(
        question: 'How does the Two-Pointer technique find pair sums in a sorted array?',
        answer: 'Left pointer starts at index 0 and right pointer starts at index n-1. If sum is too small, advance left pointer; if sum is too large, decrement right pointer. Runs in O(n) time and O(1) space.',
        difficulty: 'medium',
        topic: 'Searching',
      ),
    ],
    'graph algorithms': [
      const QuestionSuggestion(
        question: 'When is BFS preferred over DFS for graph traversal?',
        answer: 'BFS (Breadth-First Search using a Queue) is preferred for finding the shortest path on unweighted graphs level-by-level. DFS (Depth-First Search using Stack/recursion) is ideal for topological sort and cycle detection.',
        difficulty: 'medium',
        topic: 'Graph Algorithms',
      ),
      const QuestionSuggestion(
        question: 'What is Dijkstra’s Algorithm and when does it fail?',
        answer: 'A greedy algorithm using a priority queue to find shortest paths from a single source on weighted graphs in O((V+E) log V). It fails if any edge has a negative weight.',
        difficulty: 'hard',
        topic: 'Graph Algorithms',
      ),
    ],
    'dynamic programming': [
      const QuestionSuggestion(
        question: 'What two properties are required for Dynamic Programming to apply?',
        answer: '1) Optimal Substructure (the global optimal solution can be constructed from optimal sub-solutions) and 2) Overlapping Subproblems (subproblems are computed repeatedly).',
        difficulty: 'medium',
        topic: 'Dynamic Programming',
      ),
      const QuestionSuggestion(
        question: 'What is Memoization vs Tabulation in Dynamic Programming?',
        answer: 'Memoization is Top-Down recursion with caching of subproblem results. Tabulation is Bottom-Up iterative calculation filling an array from base cases up to the target answer.',
        difficulty: 'medium',
        topic: 'Dynamic Programming',
      ),
    ],
    'sorting': [
      const QuestionSuggestion(
        question: 'Why is QuickSort widely preferred over MergeSort for in-memory arrays?',
        answer: 'QuickSort sorts in-place using O(1) extra memory and has superior CPU cache locality, whereas MergeSort requires O(n) auxiliary memory for merging buffers.',
        difficulty: 'medium',
        topic: 'Sorting',
      ),
      const QuestionSuggestion(
        question: 'What is a Stable Sorting Algorithm?',
        answer: 'A sorting algorithm that preserves the original relative order of duplicate elements with identical sort keys (e.g. MergeSort and InsertionSort are stable; QuickSort is not).',
        difficulty: 'medium',
        topic: 'Sorting',
      ),
    ],
    'complexity analysis': [
      const QuestionSuggestion(
        question: 'What is Big-O notation vs Big-Omega and Big-Theta?',
        answer: 'Big-O describes an asymptotic upper bound (worst-case scenario). Big-Omega describes a lower bound (best-case). Big-Theta describes a tight bound where upper and lower match.',
        difficulty: 'easy',
        topic: 'Complexity Analysis',
      ),
    ],
    'data structures': [
      const QuestionSuggestion(
        question: 'What is the difference between Array and Linked List in memory and access speed?',
        answer: 'Arrays allocate contiguous memory blocks allowing O(1) random index access. Linked Lists allocate separate nodes with pointers allowing O(1) insertions at known nodes but O(n) sequential lookups.',
        difficulty: 'easy',
        topic: 'Data Structures',
      ),
      const QuestionSuggestion(
        question: 'How do Hash Tables resolve hash collisions?',
        answer: '1) Separate Chaining (each bucket stores a linked list or balanced tree of colliding entries), or 2) Open Addressing (probing linearly or quadratically for the next unoccupied slot).',
        difficulty: 'medium',
        topic: 'Data Structures',
      ),
    ],

    // ===== Programming Topics =====
    'oop concepts': [
      const QuestionSuggestion(
        question: 'What are the 4 fundamental pillars of Object-Oriented Programming?',
        answer: '1) Encapsulation (bundling data and methods), 2) Abstraction (hiding complex internal details), 3) Inheritance (code reuse across hierarchies), 4) Polymorphism (overriding behaviors dynamically).',
        difficulty: 'easy',
        topic: 'OOP Concepts',
      ),
      const QuestionSuggestion(
        question: 'What is Method Overloading vs Method Overriding?',
        answer: 'Overloading defines multiple methods with the same name but different signatures in the same class. Overriding redefines a parent class method in a child class with identical signature.',
        difficulty: 'easy',
        topic: 'OOP Concepts',
      ),
    ],
    'design principles': [
      const QuestionSuggestion(
        question: 'What do the letters in SOLID principles represent?',
        answer: 'S: Single Responsibility, O: Open/Closed, L: Liskov Substitution, I: Interface Segregation, D: Dependency Inversion.',
        difficulty: 'medium',
        topic: 'Design Principles',
      ),
      const QuestionSuggestion(
        question: 'Explain the Open/Closed Principle (OCP).',
        answer: 'Software entities (classes, modules, functions) should be open for extension (adding new behavior via inheritance/interfaces), but closed for modification of existing source code.',
        difficulty: 'medium',
        topic: 'Design Principles',
      ),
    ],
    'design patterns': [
      const QuestionSuggestion(
        question: 'What is the Singleton Pattern and what are its potential drawbacks?',
        answer: 'Ensures a class has only one instance and provides a global access point. Drawbacks include hidden global state, tight coupling, difficult unit testing, and multithreading synchronization bugs.',
        difficulty: 'medium',
        topic: 'Design Patterns',
      ),
      const QuestionSuggestion(
        question: 'What is the Observer Pattern and when is it used?',
        answer: 'A behavioral design pattern where an object (Subject) maintains a list of subscribers (Observers) and notifies them automatically of state changes (e.g. event listeners, reactive UI streams).',
        difficulty: 'medium',
        topic: 'Design Patterns',
      ),
    ],
    'memory management': [
      const QuestionSuggestion(
        question: 'How does Garbage Collection (GC) Mark-and-Sweep work?',
        answer: 'The GC traverses from root references (stack variables, static globals) marking all reachable objects in heap memory. In the sweep phase, it deallocates all unmarked memory.',
        difficulty: 'medium',
        topic: 'Memory Management',
      ),
      const QuestionSuggestion(
        question: 'What causes Memory Leaks in managed languages like Dart or Java?',
        answer: 'Holding active references to objects that are no longer needed (e.g. uncancelled stream subscriptions, static collections, event listeners), preventing Garbage Collection.',
        difficulty: 'medium',
        topic: 'Memory Management',
      ),
    ],
    'async programming': [
      const QuestionSuggestion(
        question: 'What is Concurrency vs Parallelism?',
        answer: 'Concurrency is structuring a program into multiple independent execution paths (e.g. async I/O on 1 CPU core). Parallelism is executing multiple computations simultaneously across multiple CPU cores.',
        difficulty: 'medium',
        topic: 'Async Programming',
      ),
      const QuestionSuggestion(
        question: 'What is a Deadlock and what are the 4 conditions for it to occur?',
        answer: 'A state where two or more threads are permanently blocked waiting for locks held by each other. Requires Mutual Exclusion, Hold and Wait, No Preemption, and Circular Wait.',
        difficulty: 'hard',
        topic: 'Async Programming',
      ),
    ],
    'clean code': [
      const QuestionSuggestion(
        question: 'What are DRY and KISS principles in software engineering?',
        answer: 'DRY (Don\'t Repeat Yourself) avoids duplicating logic across a codebase. KISS (Keep It Simple, Stupid) emphasizes choosing simple, understandable implementations over over-engineering.',
        difficulty: 'easy',
        topic: 'Clean Code',
      ),
    ],

    // ===== Database Topics =====
    'sql vs nosql': [
      const QuestionSuggestion(
        question: 'When should you choose SQL over NoSQL databases?',
        answer: 'Choose SQL (Relational) for structured tabular data, strict ACID transaction guarantees, and complex multi-table joins. Choose NoSQL for dynamic schema flexibility, unstructured documents, and massive horizontal scaling.',
        difficulty: 'easy',
        topic: 'SQL vs NoSQL',
      ),
      const QuestionSuggestion(
        question: 'Explain the CAP Theorem in distributed databases.',
        answer: 'A distributed database system can provide at most two out of three guarantees: Consistency (all nodes see latest data), Availability (every request receives a response), and Partition Tolerance (system functions despite network drops).',
        difficulty: 'medium',
        topic: 'SQL vs NoSQL',
      ),
    ],
    'transactions & acid': [
      const QuestionSuggestion(
        question: 'What do ACID properties guarantee in database transactions?',
        answer: 'Atomicity (all operations succeed or whole transaction rolls back), Consistency (rules/constraints maintained), Isolation (transactions execute independently), Durability (committed data survives crashes).',
        difficulty: 'easy',
        topic: 'Transactions & ACID',
      ),
      const QuestionSuggestion(
        question: 'What are the 4 standard Database Isolation Levels?',
        answer: 'Read Uncommitted (allows dirty reads) < Read Committed < Repeatable Read (prevents non-repeatable reads) < Serializable (strict isolation, prevents phantom reads).',
        difficulty: 'hard',
        topic: 'Transactions & ACID',
      ),
    ],
    'indexing & performance': [
      const QuestionSuggestion(
        question: 'Why do B-Tree Indexes speed up SELECT queries but slow down INSERTs?',
        answer: 'Indexes provide logarithmic O(log n) tree lookups for SELECT/WHERE clauses, but every INSERT, UPDATE, or DELETE requires rebalancing and writing changes to the index structure on disk.',
        difficulty: 'medium',
        topic: 'Indexing & Performance',
      ),
      const QuestionSuggestion(
        question: 'What is a Composite Index and the Leftmost Prefix rule?',
        answer: 'An index created on multiple columns (colA, colB). The database engine can only use the index for queries that filter on the leftmost column (colA) or (colA, colB) in order.',
        difficulty: 'medium',
        topic: 'Indexing & Performance',
      ),
    ],
    'sql queries & joins': [
      const QuestionSuggestion(
        question: 'What is the difference between INNER JOIN, LEFT JOIN, and FULL OUTER JOIN?',
        answer: 'INNER JOIN returns only rows with matching keys in both tables. LEFT JOIN returns all rows from the left table with matched right rows or NULL. FULL JOIN returns all rows from both tables.',
        difficulty: 'easy',
        topic: 'SQL Queries & Joins',
      ),
      const QuestionSuggestion(
        question: 'What is the difference between WHERE and HAVING clauses in SQL?',
        answer: 'WHERE filters individual rows before grouping or aggregation occurs. HAVING filters groups after the GROUP BY and aggregate functions (COUNT, SUM, AVG) have executed.',
        difficulty: 'easy',
        topic: 'SQL Queries & Joins',
      ),
    ],
    'schema normalization': [
      const QuestionSuggestion(
        question: 'What are 1NF, 2NF, and 3NF in Database Normalization?',
        answer: '1NF: Atomic column values with no repeating groups. 2NF: 1NF + all non-key attributes depend on whole primary key. 3NF: 2NF + no transitive functional dependencies between non-key attributes.',
        difficulty: 'medium',
        topic: 'Schema Normalization',
      ),
    ],

    // ===== Dart Topics =====
    'null safety': [
      const QuestionSuggestion(
        question: 'What is Sound Null Safety in Dart and what are its benefits?',
        answer: 'Types are non-nullable by default. The Dart analyzer and runtime guarantee that non-nullable types can never contain null, preventing NullPointerException crashes and enabling ahead-of-time compiler optimizations.',
        difficulty: 'easy',
        topic: 'Null Safety',
      ),
      const QuestionSuggestion(
        question: 'What is the difference between the ? and ! (bang) operators in Dart?',
        answer: '? denotes nullable types or optional property access. ! asserts that a nullable expression is non-null at runtime, throwing a runtime exception if null is encountered.',
        difficulty: 'easy',
        topic: 'Null Safety',
      ),
      const QuestionSuggestion(
        question: 'When should you use the \'late\' keyword in Dart?',
        answer: 'To declare a non-nullable variable that will be initialized after the constructor runs, or to lazily compute an expensive variable only when it is first accessed.',
        difficulty: 'medium',
        topic: 'Null Safety',
      ),
    ],
    'async & streams': [
      const QuestionSuggestion(
        question: 'What is the difference between Future and Stream in Dart?',
        answer: 'A Future represents a single computation/value resolved at a future time. A Stream delivers a continuous sequence of asynchronous events or data over time.',
        difficulty: 'easy',
        topic: 'Async & Streams',
      ),
      const QuestionSuggestion(
        question: 'What is a Single-Subscription Stream vs Broadcast Stream?',
        answer: 'Single-subscription streams only allow one listener for their lifetime and buffer events. Broadcast streams allow multiple listeners simultaneously and drop events when no listener is active.',
        difficulty: 'medium',
        topic: 'Async & Streams',
      ),
    ],
    'variables & constants': [
      const QuestionSuggestion(
        question: 'What is the difference between \'final\' and \'const\' in Dart?',
        answer: '\'final\' variables are single-assignment variables evaluated at runtime. \'const\' values are compile-time constants that create canonical, deeply immutable instances in memory.',
        difficulty: 'easy',
        topic: 'Variables & Constants',
      ),
    ],
    'mixins & classes': [
      const QuestionSuggestion(
        question: 'What is a Mixin in Dart and how is it used with the \'with\' keyword?',
        answer: 'A mixin is a way to reuse a class\'s code in multiple class hierarchies without traditional single-inheritance limitations. Applied to classes using the \'with\' keyword.',
        difficulty: 'medium',
        topic: 'Mixins & Classes',
      ),
      const QuestionSuggestion(
        question: 'What are Extension Methods in Dart?',
        answer: 'A language feature that allows developers to add new methods and getters to existing libraries or SDK types (e.g. String, List) without modifying source code or subclassing.',
        difficulty: 'easy',
        topic: 'Mixins & Classes',
      ),
    ],
    'isolates & concurrency': [
      const QuestionSuggestion(
        question: 'How does Dart execute concurrent tasks with Isolates?',
        answer: 'Dart code runs inside single-threaded Isolates with their own private memory heaps and event loops. Multiple Isolates run on different CPU cores and communicate strictly via message ports.',
        difficulty: 'hard',
        topic: 'Isolates & Concurrency',
      ),
    ],
    'flutter widgets': [
      const QuestionSuggestion(
        question: 'What is the difference between StatelessWidget and StatefulWidget?',
        answer: 'StatelessWidget describes UI that depends solely on configuration parameters and does not change dynamically. StatefulWidget manages mutable State that triggers rebuilds via setState().',
        difficulty: 'easy',
        topic: 'Flutter Widgets',
      ),
      const QuestionSuggestion(
        question: 'What is BuildContext in Flutter and why is it important?',
        answer: 'BuildContext is a handle to the location of a widget in the Element tree hierarchy. It is used to look up InheritedWidgets (Theme, MediaQuery, Navigator) and manage layout constraints.',
        difficulty: 'medium',
        topic: 'Flutter Widgets',
      ),
    ],

    // ===== General Topics =====
    'git & version control': [
      const QuestionSuggestion(
        question: 'What is the difference between git merge and git rebase?',
        answer: 'git merge creates a new merge commit combining history branches. git rebase rewrites project history by linearly replaying your commits on top of the target branch tip for a clean linear history.',
        difficulty: 'medium',
        topic: 'Git & Version Control',
      ),
      const QuestionSuggestion(
        question: 'What is git stash and when should you use it?',
        answer: 'git stash temporarily shelves (stashes) uncommitted modifications in your working directory, allowing you to switch branches or pull updates without committing incomplete code.',
        difficulty: 'easy',
        topic: 'Git & Version Control',
      ),
      const QuestionSuggestion(
        question: 'How do you undo the most recent commit while keeping your file changes?',
        answer: 'Run \'git reset --soft HEAD~1\'. This moves HEAD back by one commit while preserving all changed files as staged in your working directory.',
        difficulty: 'easy',
        topic: 'Git & Version Control',
      ),
    ],
    'ci/cd & devops': [
      const QuestionSuggestion(
        question: 'What is the difference between Continuous Integration (CI) and Continuous Delivery (CD)?',
        answer: 'CI automatically builds and runs automated test suites every time code is committed. CD automatically packages and releases verified code to staging or production environments.',
        difficulty: 'easy',
        topic: 'CI/CD & DevOps',
      ),
      const QuestionSuggestion(
        question: 'What is the difference between Docker Containers and Virtual Machines (VMs)?',
        answer: 'VMs virtualize the complete hardware stack and run separate guest operating systems. Containers share the host OS kernel and isolate user spaces, making them lighter, faster to boot, and resource-efficient.',
        difficulty: 'medium',
        topic: 'CI/CD & DevOps',
      ),
    ],
    'authn vs authz': [
      const QuestionSuggestion(
        question: 'What is the fundamental difference between Authentication and Authorization?',
        answer: 'Authentication (AuthN) verifies WHO a user is (e.g. password, biometric check). Authorization (AuthZ) verifies WHAT resources or actions a user is permitted to access.',
        difficulty: 'easy',
        topic: 'AuthN vs AuthZ',
      ),
      const QuestionSuggestion(
        question: 'What are the 3 parts of a JSON Web Token (JWT)?',
        answer: '1) Header (token type and signing algorithm), 2) Payload (claims such as user ID, role, and expiration), and 3) Signature (HMAC/RSA hash verifying token authenticity).',
        difficulty: 'medium',
        topic: 'AuthN vs AuthZ',
      ),
    ],
    'networking & security': [
      const QuestionSuggestion(
        question: 'What is the difference between HTTP and HTTPS?',
        answer: 'HTTPS encrypts data in transit using TLS (Transport Layer Security) encryption, preventing eavesdropping, tampering, and Man-in-the-Middle (MitM) attacks.',
        difficulty: 'easy',
        topic: 'Networking & Security',
      ),
      const QuestionSuggestion(
        question: 'How does DNS (Domain Name System) work?',
        answer: 'DNS resolves human-readable domain names (like example.com) into machine-readable numerical IP addresses (like 93.184.216.34) through a hierarchical network of nameservers.',
        difficulty: 'easy',
        topic: 'Networking & Security',
      ),
    ],
    'architecture patterns': [
      const QuestionSuggestion(
        question: 'What is the difference between Monolithic and Microservices architecture?',
        answer: 'Monoliths package all modules into a single unified codebase and deployment unit. Microservices decompose functionality into independently deployable, modular services communicating via network APIs.',
        difficulty: 'medium',
        topic: 'Architecture Patterns',
      ),
      const QuestionSuggestion(
        question: 'What is Clean Architecture and what is the Dependency Rule?',
        answer: 'An architectural pattern organizing code into concentric layers (Entities, Use Cases, Interfaces, Frameworks). The Dependency Rule states that code dependencies must always point inward toward high-level policies.',
        difficulty: 'medium',
        topic: 'Architecture Patterns',
      ),
    ],
  };
}

class QuestionSuggestion {
  final String question;
  final String answer;
  final String difficulty;
  final String topic;

  const QuestionSuggestion({
    required this.question,
    required this.answer,
    this.difficulty = 'medium',
    this.topic = '',
  });
}

