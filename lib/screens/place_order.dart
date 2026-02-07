import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/address_info.dart';
import 'package:open_fashion/components/cart_widget.dart';
import 'package:open_fashion/components/custom_appbar.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/components/dailog.dart';
import 'package:open_fashion/components/header.dart';
import 'package:open_fashion/components/shipping_method.dart';
import 'package:open_fashion/core/colors.dart';
import 'package:open_fashion/screens/add_address.dart';
import 'package:open_fashion/screens/add_card.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.descrp,
    required this.qty,
    required this.total,
    required this.price,
  });
  final String image;
  final String name;
  final int price;
  final String descrp;
  final int qty;
  final int total;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  // ignore: unused_field
  dynamic _savedAddress;
  dynamic _savedCard;
  late int selectedQty;

  @override
  void initState() {
    super.initState();
    selectedQty = widget.qty; // Initialize with the passed quantity
  }
  // ignore: unused_element

  // address
  void _openAddress(context) async {
    // ignore: unused_local_variable
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddAddress()),
    );

    if (addressData != null) {
      setState(() {
        _savedAddress = addressData;
      });
    }
  }

  void _editAddress(context) async {
    final newAddress = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddAddress(editData: _savedAddress),
      ),
    );
    setState(() {
      _savedAddress = newAddress;
    });
  }

  //card
  void _openCard(context) async {
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddCard()),
    );

    if (cardData != null) {
      setState(() {
        _savedCard = cardData;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isBlackk: false),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(title: "Chekout"),
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : CustomText(
                      text: "Shopping address".toUpperCase(),
                      color: Colors.black38,
                      size: 16,
                    ),
              Gap(13),

              // address info
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    _savedAddress != null
                        ? AddressInfo(
                            savedAddress: _savedAddress,
                            onTap: () {
                              _editAddress(context);
                            },
                          )
                        : SizedBox.shrink(),
                    Gap(20),
                    _savedAddress == null
                        ? GestureDetector(
                            onTap: () {
                              _openAddress(context);
                            },
                            child: customContainer(
                              "Add shiping address",
                              Icons.add,
                              false,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),

              Gap(30),

              //Shipping Method
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : ShippingMethod(),

              //Payment Method
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : CustomText(
                      text: "Payment method".toUpperCase(),
                      color: Colors.black38,
                      size: 16,
                    ),
              Gap(20),

              _savedCard != null
                  ? Column(
                      children: [
                        Divider(color: Colors.grey.shade300),
                        Gap(20),
                        Row(
                          children: [
                            SvgPicture.asset(
                              "assets/svgs/Mastercard.svg",
                              width: 40,
                            ),
                            Gap(10),
                            CustomText(
                              text: "Master Card ending",
                              color: Colors.black,
                            ),
                            Gap(10),
                            CustomText(
                              text:
                                  "•••${_savedCard['number'].toString().substring(_savedCard['number'].length - 2)}",
                              color: Colors.black,
                            ),
                            Spacer(),
                            SvgPicture.asset("assets/svgs/arrow.svg"),
                          ],
                        ),
                        Gap(20),
                        Divider(color: Colors.grey.shade300),
                      ],
                    )
                  : GestureDetector(
                      onTap: () {
                        _openCard(context);
                      },
                      child: customContainer(
                        "Select payment method",
                        Icons.keyboard_arrow_down_sharp,
                        false,
                      ),
                    ),

              Gap(20),
              _savedCard != null && _savedAddress != null
                  ? CartWidget(
                      image: widget.image,

                      name: widget.name,
                      descp: widget.descrp,
                      qty: widget.qty,

                      price: widget.price,

                      onChanged: (qty) => setState(() => selectedQty = qty),
                    )
                  : SizedBox.shrink(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "Total", color: AppColors.primary),
                  CustomText(
                    text: "\$ ${widget.price * selectedQty}",
                    color: Colors.red.shade200,
                  ),
                ],
              ),
              Gap(20),
              Button(
                isSvgg: true,
                title: "Place Order",
                onTap: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,

                    builder: (context) {
                      return Dialog(
                        child: CustomDailog(),

                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customContainer(text, icon, isFree) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 13),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(100),
    ),
    width: double.infinity,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(text: text, color: Colors.black),
        Spacer(),
        isFree
            ? CustomText(text: 'FREE', color: Colors.black)
            : SizedBox.shrink(),
        Gap(15),

        Icon(icon),
      ],
    ),
  );
}
