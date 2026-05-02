import 'package:flutter/material.dart';

void main() => runApp(const WhatsAppClone());

class WhatsAppClone extends StatelessWidget {
  const WhatsAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B141B),
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF168C4B),
        elevation: 0,
        leadingWidth: 80,
        leading: Row(
          children: [
            const SizedBox(width: 10),
            const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
            const SizedBox(width: 5),
            const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage('https://t3.ftcdn.net/jpg/06/99/46/60/360_F_699466075_DaPTBNlNQTOwwjkOiFEoOvzDV0ByXR9E.jpg'), // صورة بروفايل من الإنترنت
            ),
          ],
        ),
        title: const Text(
          "Ahmed Ali",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.call, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.videocam, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://camo.githubusercontent.com/c42c83df2fd1e442ef1e0ed69cc20d21f65308fc2f0dca2a8035360738d49c8c/68747470733a2f2f7765622e77686174736170702e636f6d2f696d672f62672d636861742d74696c652d6461726b5f61346265353132653731393562366237333364393131306234303866303735642e706e67'),
            repeat: ImageRepeat.repeat,
            opacity: 0.08,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  ChatBubble(text: "Hello !", isMe: false),
                  ChatBubble(text: "Hello !", isMe: true),
                  ChatBubble(
                    text: "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It's like the universe loves to surprise us when we least expect it!",
                    isMe: false,
                  ),
                  ChatBubble(
                    title: "what a Great Content Tp learn Flutter",
                    imageUrl: 'https://www.opendart.com/assets/images/flutter-kursu-flutter-egitimi.png',
                    isMe: false,
                  ),
                  ChatBubble(text: "what a Great Content Tp learn Flutter", isMe: true),
                ],
              ),
            ),
            const BottomInputBar(),
          ],
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String? text;
  final String? title;
  final String? imageUrl;
  final bool isMe;

  const ChatBubble({super.key, this.text, this.title, this.imageUrl, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF232D36) : const Color(0xFF168C4B),
          borderRadius: BorderRadius.only(
            bottomLeft: const Radius.circular(15),
            bottomRight: const Radius.circular(15),
            topLeft: Radius.circular(isMe ? 15 : 0),
            topRight: Radius.circular(isMe ? 0 : 15),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Text(title!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
            ],
            if (imageUrl != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(imageUrl!),
              ),
              const SizedBox(height: 8),
            ],
            if (text != null)
              Text(text!, style: const TextStyle(color: Colors.white, fontSize: 15)),
          ],
        ),
      ),
    );
  }
}

class BottomInputBar extends StatelessWidget {
  const BottomInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: const Color(0xFF0B141B),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF168C4B), width: 1),
              ),
              child: const Row(
                children: [
                  Icon(Icons.camera_alt_outlined, color: Colors.white70),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Type a Message ...",
                        hintStyle: TextStyle(color: Colors.white38, fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Icon(Icons.send, color: Colors.white),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          const CircleAvatar(
            backgroundColor: Color(0xFF168C4B),
            radius: 25,
            child: Icon(Icons.mic, color: Colors.white),
          ),
        ],
      ),
    );
  }
}