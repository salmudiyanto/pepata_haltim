import 'package:flutter/material.dart';
import 'package:pepata_haltim/const.dart';

class MaterialListItem extends StatelessWidget {
  final Widget title;
  final Widget description;
  final VoidCallback onPressed;

  const MaterialListItem({
    super.key,
    required this.title,
    required this.description,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
      padding: const EdgeInsets.all(5),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      margin: const EdgeInsets.only(left: 15, top: 0),
                      child: title),
                  Container(
                      margin: const EdgeInsets.only(left: 15, top: 2),
                      child: description),
                ],
              )),
              Container(
                width: 60,
                height: 30,
                margin: const EdgeInsets.only(right: 5),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(20),
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                ),
                child: MaterialButton(
                    padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
                    splashColor: AppConstants.secondColor,
                    highlightColor: AppConstants.primaryColor,
                    onPressed: onPressed,
                    child: const Text("Detail")),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(10, 10, 0, 0),
            height: 1,
            color: Colors.black.withAlpha(30),
          ),
        ],
      ),
    );
  }
}
