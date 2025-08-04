import 'package:flutter/material.dart';

import '../models/item_model.dart';

class SliderContainer extends StatefulWidget {
  const SliderContainer({super.key, required this.item});
  final ItemModel item;

  @override
  State<SliderContainer> createState() => _SliderContainerState();
}

class _SliderContainerState extends State<SliderContainer> {
  bool isOn = false;
  double sliderValue = 0;
  double containerHeight = 125;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: IgnorePointer(
            ignoring: isOn,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOutCubic,
              height: containerHeight,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                color: isOn ? Colors.white : Colors.grey,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(36),
                  topLeft: Radius.circular(36),
                  topRight: Radius.circular(36),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black54,
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
            ),
          ),
        ),

        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            height: containerHeight,
            width: 80 + sliderValue * 2,
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            decoration: BoxDecoration(
              color: isOn ? Colors.green : null,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(36),
                topRight: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),
          ),
        ),
        Opacity(
          opacity: 0,
          child: Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              height: containerHeight,
              width: 280,
              child: Slider(
                max: 100,
                min: 0,
                value: sliderValue,
                onChanged: (val) {
                  isOn
                      ? setState(() {
                          sliderValue = val;
                        })
                      : null;
                },
              ),
            ),
          ),
        ),
        Row(
          children: [
            Spacer(flex: 1),
            Column(
              spacing: 30,
              children: [
                widget.item.icon,
                SizedBox(
                  width: 40,
                  child: Text(
                    '${sliderValue.toInt()} %',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Spacer(flex: 2),
            Column(
              spacing: 30,
              children: [
                Text(
                  widget.item.title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('5 K W', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Spacer(flex: 2),
          ],
        ),
        Positioned(
          right: 30,
          child: Switch(
            value: isOn,
            onChanged: (bool value) {
              setState(() {

                isOn = !isOn;
              });
            },
          ),
        ),
      ],
    );
  }
}
