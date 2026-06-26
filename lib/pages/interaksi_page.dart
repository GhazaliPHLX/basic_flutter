import 'package:flutter/material.dart';

class InteraksiPage extends StatefulWidget {
  const InteraksiPage({super.key});

  @override
  State<InteraksiPage> createState() => _InteraksiPageState();
}

class _InteraksiPageState extends State<InteraksiPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Interaction Page", style: TextStyle(fontWeight: .w600)),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                child: const Text("Snackbar"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Data Ini Telah Dihapus"),
                      action: SnackBarAction(label: "Undo", onPressed: () {}),
                    ),
                  );
                },
              ),
              ElevatedButton(
                child: const Text("Alert Dialog"),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Warning"),
                      content: Text(
                        "Your Device in Vulnerable State, want to start repairing?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Yes"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("NO"),
                        ),
                      ],
                    ),
                  );
                },
              ),
              // ElevatedButton(
              //   child: const Text("Simple Dialog"),
              //   onPressed: () async{
              //     final string? pilihan = await showDialog(
              //       context: context, builder: (context) => SimpleDialog(
              //         title: Text("Pilih Metode Pembayaran"),
              //         children: [
              //           SimpleDialogOption(
              //             child: ListTile(
              //               leading: Icon(Icons.access_alarm),
              //               title: Text("Transfer Bank"),
              //               subtitle: Text("BCA, Mandiri, etc"),
              //             ),
              //             onPressed: () {
              //               Navigator.pop(context);
              //             },
              //           ),
              //           SimpleDialogOption(
              //             child: ListTile(
              //               leading: Icon(Icons.attach_money_rounded),
              //               title: Text("QRIS"),
              //               subtitle: Text("E-Wallet, M-Banking, etc"),
              //             ),
              //             onPressed: () {
              //               Navigator.pop(context);
              //             },
              //           )
              //         ],
              //       )
              //       );
              //       if(pilihan != null){
              //         ScaffoldMessenger.of(context).
              //       }
              //   },
              // ),
              ElevatedButton(
                child: const Text("Bottomsheet"),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: Column(
                        mainAxisSize: .min,
                        children: [
                          Container(
                            width: 40,
                            height: 4,
                            margin: EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: .circular(2),
                            ),
                          ),
                          Text("data"),
                          SizedBox(height: 8),
                          ListTile(
                            leading: Icon(Icons.account_circle),
                            title: Text("Data1"),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            leading: Icon(Icons.account_circle),
                            title: Text("Data2"),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    ),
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
