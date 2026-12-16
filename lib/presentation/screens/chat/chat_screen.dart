import 'package:flutter/material.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/474x/7b/56/9b/7b569b4e003718d3e3f6e3c96e7d083d.jpg',
            ),
          ),
        ),
        title: const Text('Chat Bot'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  final List<Message> _demoMessages = [
    Message(text: 'Hola, ¿cómo estás?', fromWho: FromWho.me),
    Message(text: '¿Todo listo para hoy?', fromWho: FromWho.me),
  ];

  _ChatView();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _demoMessages.length,
                itemBuilder: (context, index) {
                  final message = _demoMessages[index];
                  return (message.fromWho == FromWho.hers)
                      ? HerMessageBubble(message: message)
                      : MyMessageBubble(message: message);
                },
              ),
            ),
            MessageFieldBox(
              onValue: (value) {
                // Se conectará con Provider en el siguiente paso
              },
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}