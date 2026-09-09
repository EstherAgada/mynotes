//Now this is where the actual loading screen is created.

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mynotes/helpers/loading/loading_screen_controller.dart';

class LoadingScreen {
  // Creates ONE shared LoadingScreen object.
  static final LoadingScreen _shared = LoadingScreen._sharedInstance();
  factory LoadingScreen.instance() => _shared;
  LoadingScreen._sharedInstance();

  LoadingScreenController? controller;

  //Try to update the existing loading screen. If that works, stop. Otherwise, create a new loading screen.
  void show({required BuildContext context, required String text}) {
    if (controller?.update(text) ?? false) {
      return;
    } else {
      controller = showOverlay(context: context, text: text);
    }
  }

  //If a loading screen exists, close it. Then forget about its controller.
  void hide() {
    controller?.close();
    controller = null;
  }

  LoadingScreenController showOverlay({
    required BuildContext context,
    required String text,
  }) {
    final textController = StreamController<String>();
    textController.add(text);

    final state = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    //OverlayEntry = "The loading screen I want to put on top."
    // Create the widget that will appear
    // on top of the current screen.
    final overlay = OverlayEntry(
      builder: (context) {
        return Material(
          color: Colors.black.withAlpha(150),
          child: Center(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: size.width * 0.8,
                maxHeight: size.height * 0.8,
                minWidth: size.width * 0.5,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 10),
                      const CircularProgressIndicator(),
                      const SizedBox(height: 20),
                      // Listen to the _text stream.
                      StreamBuilder<String>(
                        stream: textController.stream,
                        builder: (context, snapshot) {
                          // If text exists, display it. Otherwise, display an empty container.
                          if (snapshot.hasData) {
                            return Text(
                              snapshot.data as String,
                              textAlign: TextAlign.center,
                            );
                            // Otherwise display nothing.
                          } else {
                            return Container();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
    //This is where the overlay actually gets displayed.
    state.insert(overlay);

    // Return the "remote control"
    // for this loading screen.
    return LoadingScreenController(
      // CLOSE button.
      close: () {
        textController.close();
        overlay.remove();
        return true;
      },
      // UPDATE button.
      update: (text) {
        textController.add(text);
        return true;
      },
    );
  }
}
