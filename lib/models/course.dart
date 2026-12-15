
class Course {
  final String id;
  final String title;
  final String description;
  final String topics;
  final String outcomes;

  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.topics,
    required this.outcomes,
  });
}

const List<Course> sampleCourses = [
  Course(
    id: 'IT101',
    title: 'Introduction to Computing',
    description:
        'This subject introduces students to the basic concepts of computing and information technology. It discusses how computers work, how information is processed, and how technology is used in education, business, communication, and everyday activities. Students will also learn about the importance of computers in modern society.',
    topics:
        'Computer History, Computer Hardware, Software, Operating Systems, Input and Output Devices, Information Technology',
    outcomes:
        'Students will be able to identify the main components of a computer, explain basic computing concepts, and describe the role of information technology in everyday life.',
  ),
  Course(
    id: 'IT102',
    title: 'Programming 1',
    description:
        'This course introduces students to the fundamentals of computer programming. It focuses on developing logical thinking and problem-solving skills through writing simple programs. Students will learn how to use variables, data types, operators, conditional statements, loops, and functions to create basic applications.',
    topics:
        'Programming Fundamentals, Variables, Data Types, Operators, Conditional Statements, Loops, Functions',
    outcomes:
        'Students will be able to understand basic programming structures, create simple programs, identify and correct common errors, and apply logical solutions to programming problems.',
  ),
  Course(
    id: 'IT103',
    title: 'Web Development',
    description:
        'This subject teaches students the basic principles of creating and designing websites. It introduces the structure of web pages, visual styling, and interactive features. Students will practice using web technologies to create organized and user-friendly websites while learning how different website elements work together.',
    topics:
        'HTML, CSS, Website Structure, Web Design, Navigation, Basic JavaScript, Responsive Layout',
    outcomes:
        'Students will be able to create basic web pages, apply styling to website elements, organize website content, and develop a simple functional website.',
  ),
  Course(
    id: 'IT104',
    title: 'Database Management',
    description:
        'This course introduces the concepts and practices involved in storing, organizing, and managing data. Students will learn how databases help organizations maintain accurate information. The subject also covers database design, tables, relationships, basic SQL commands, and the importance of data security and proper data management.',
    topics:
        'Database Concepts, Database Design, Tables, Primary Keys, Foreign Keys, SQL, Data Management',
    outcomes:
        'Students will be able to explain database concepts, design simple database tables, understand relationships between data, and perform basic database operations using SQL.',
  ),
  Course(
    id: 'IT105',
    title: 'Networking 1',
    description:
        'This subject introduces the fundamentals of computer networking and communication. Students will explore how computers and other devices connect to share information and resources. It discusses common network types, network devices, IP addressing, network topologies, and the basic principles of reliable network communication.',
    topics:
        'Network Fundamentals, LAN, WAN, Network Devices, IP Addressing, Network Topologies, Data Communication',
    outcomes:
        'Students will be able to identify networking devices, explain different types of networks, understand basic IP addressing, and describe how devices communicate within a network.',
  ),
  Course(
    id: 'IT106',
    title: 'Mobile Application Development',
    description:
        'This course introduces the process of designing and developing applications for mobile devices. Students will explore mobile application structure, user interface design, widgets, navigation, and basic programming concepts using Flutter and Dart. Through practical activities, students will learn how to build simple and interactive mobile applications.',
    topics:
        'Mobile Development, Flutter, Dart, Widgets, User Interface Design, Navigation, Application Testing',
    outcomes:
        'Students will be able to explain the basic structure of a mobile application, use Flutter widgets, design simple user interfaces, and develop a basic working mobile application.',
  ),
];
