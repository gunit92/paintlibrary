import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/notification_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';

class All_Notification extends HookConsumerWidget {
  const All_Notification({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationAsyncValue = ref.watch(notificationStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationStateProvider.notifier).fetchNotification(context, ref);
      });
      return null;
    }, []);

    // Determine if it's a mobile device based on screen width
    final bool isMobile = MediaQuery.of(context).size.width < 600; // Typical mobile threshold

    return Container(
      constraints: BoxConstraints(
        maxWidth: isMobile ? 250 : 350, // Maximum width: 300 for mobile, 400 for web
        minWidth: 200,
        minHeight: isMobile? 250 : 400// Minimum width
      ),
      height: MediaQuery.of(context).size.height * 0.5, // Responsive height
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity, // Full width of parent
            color: KConstantColors.primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Center(
              child: Text(
                "Notifications",
                style: TextStyle(
                  fontSize: isMobile ? 30 : 24, // Larger on mobile (30), smaller on web (24)
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const Divider(color: Colors.grey, thickness: 1),
          Expanded(
            child: notificationAsyncValue.notifications != null && notificationAsyncValue.notifications!.isNotEmpty
                ? ListView.builder(
              itemCount: notificationAsyncValue.notifications!.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: IconButton(
                              onPressed: () {
                                // Action when notification icon is clicked
                                print("Notification ${notificationAsyncValue.notifications?[index].subject} clicked");
                                // Optionally, add your custom logic here, e.g., mark as read
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Clicked: ${notificationAsyncValue.notifications?[index].subject ?? 'N/A'}"),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.notifications, color: Colors.black),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(), // Remove default padding
                              splashRadius: 24, // Add a visible tap effect
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notificationAsyncValue.notifications?[index].subject ?? "N/A",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  notificationAsyncValue.notifications?[index].body ?? "N/A",
                                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Colors.grey, thickness: 0.5),
                  ],
                );
              },
            )
                : const Center(child: Text("No Notifications Found", style: TextStyle(fontSize: 16))),
          ),
        ],
      ),
    );
  }
}