import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';

class Chat_screen extends StatefulWidget {
  const Chat_screen({super.key});

  @override
  State<Chat_screen> createState() => _Chat_screenState();
}

class _Chat_screenState extends State<Chat_screen> {
  List<String> messages = [];
  ScrollController scrollController = ScrollController();
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bot'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration:
              BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
          child: Custom_filed(fieldmodel(
            hinttext: 'Message Bot',
            controller: controller,
            suffixIcon: IconButton(
                onPressed: () => sentMessage(),
                icon: Icon(Icons.arrow_circle_up, size: context.iconsize)),
            onSubmit: (x) => sentMessage(),
          )),
        ),
      ),
      body: ListView.builder(
        itemCount: messages.length,
        controller: scrollController,
        padding: EdgeInsets.only(bottom: context.ScreenHeight / 5),
        itemBuilder: (context, index) => Align(
          alignment:
              index % 2 == 1 ? Alignment.centerLeft : Alignment.centerRight,
          child: BubbleSpecialThree(
              text: messages[index],
              textStyle: TextStyle(fontSize: context.MiddleFont),
              isSender: index % 2 == 0,
              color: index % 2 == 1
                  ? Colors.green.shade300
                  : Colors.grey.shade300),
        ),
      ),
    );
  }

  sentMessage() async {
    if (controller.text != '') {
      messages.add(controller.text);
      final model = GenerativeModel(
        model: 'gemini-1.5-flash-latest',
        apiKey: 'AIzaSyDj99izCITsZb8xltClTwDADwdsfc3Uy6k',
      );

      final prompt = controller.text;
      controller.clear();
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      print(response.text);
      messages.add(response.text ?? '');
      scrollController.animateTo(
        scrollController.position.maxScrollExtent * 1.2,
        duration: Duration(microseconds: 500),
        curve: Curves.fastOutSlowIn,
      );
      setState(() {});
    }
  }
}
