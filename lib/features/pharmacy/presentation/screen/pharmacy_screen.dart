import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:medi/features/pharmacy/presentation/widget/pharmacy_card.dart';  
import 'package:provider/provider.dart';

 import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';

 import 'package:medi/features/pharmacy/presentation/provider/pharmacy_provider.dart';
import 'package:medi/features/reminder/presentation/provider/reminder_provider.dart';
 
class PharmacyScreen extends StatefulWidget {
  const PharmacyScreen({super.key});

  @override
  State<PharmacyScreen> createState() => _PharmacyScreenState();
}

class _PharmacyScreenState extends State<PharmacyScreen> {
   File? _selectedFile;
  String? _selectedLink;
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PharmacyProvider>().loadPharmacies();
    });
  }
   Future<void> _pickFile() async {
     FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'], 
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
        _selectedLink = null;  
      });
    } else {
     }
  }

   Future<void> _enterLink() async {
    final controller = TextEditingController();
    
    await showDialog(
      context: context,
      builder: (context) => Dialog( 
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                "Enter Prescription Link",
                style: AppTextStyles.heading.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 16),
              
               TextField(
                controller: controller,
                style: AppTextStyles.body,
                decoration: InputDecoration(
                  hintText: "https://drive.google.com/...",
                  hintStyle: AppTextStyles.label,
                  filled: true,
                  fillColor: AppColors.background, 
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none, 
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 24),

               Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "Cancel",
                      style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    onPressed: () {
                      if (controller.text.isNotEmpty) {
                        setState(() {
                          _selectedLink = controller.text;
                          _selectedFile = null;
                        });
                        Navigator.pop(context);
                      }
                    },
                    child: Text(
                      "Save",
                      style: AppTextStyles.button.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
   Future<void> _handleContinue() async {
    if (_selectedFile == null && _selectedLink == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please upload a file or link first.")),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
       await context.read<ReminderProvider>().addReminder(
            title: "Prescription Upload - ${DateTime.now().toString()}",
            source: _selectedLink ?? _selectedFile!.path,
            isLink: _selectedLink != null,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Prescription Uploaded Successfully!")),
        );
         setState(() {
          _selectedFile = null;
          _selectedLink = null;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Upload Failed: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(preferredSize: Size(double.infinity, 48), child:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
           children: [
             const SizedBox(width: 12),
              Image.asset("assets/location.gif"),
              const SizedBox(width: 4),
             Text(
               "Mohali",
               style: AppTextStyles.heading.copyWith(fontSize: 16),
             ),
           ],
                        ),
        ),),
        backgroundColor: Colors.white,
        body: Column(
          children: [
              
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16,),
                     Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
                      child: Text("Pharmacy Nearby", style: AppTextStyles.heading),
                    ),
                    const SizedBox(height: 16),
                    
                     SizedBox(
                      height: 220, 
                      child: Consumer<PharmacyProvider>(
                        builder: (context, provider, _) {
                          if (provider.pharmacies.isEmpty) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            scrollDirection: Axis.horizontal,
                            itemCount: provider.pharmacies.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 16),
                            itemBuilder: (context, index) {
                              return PharmacyCard(pharmacy: provider.pharmacies[index]);
                            },
                          );
                        },
                      ),
                    ),
              
                    const SizedBox(height: 30),
              
                     Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Upload Prescription", style: AppTextStyles.heading.copyWith(fontSize: 20)),
                          const SizedBox(height: 8),
                          Text(
                            "We will show the pharmacy that fits as per\nyour prescription.",
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodySecondary.copyWith(height: 1.5),
                          ),
                          const SizedBox(height: 30),
              
                           Container(
                            padding: EdgeInsets.all(32),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),border: Border.all(color: AppColors.textPrimary)),
                             child: Row(
                              children: [
                                Expanded(
                                  child: _UploadOptionCard(
                                    icon:"assets/file.gif",
                                    label: "Upload Link",
                                    isSelected: _selectedLink != null,
                                    onTap: _enterLink,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: _UploadOptionCard(
                                    icon: "assets/upload.gif",

                                    label: "Upload File",
                                    isSelected: _selectedFile != null,
                                    onTap: _pickFile,
                                  ),
                                ),
                              ],
                                                     ),
                           ),
                          
                           if (_selectedFile != null || _selectedLink != null)
                             Padding(
                               padding: const EdgeInsets.only(top: 16),
                               child: Container(
                                 padding: const EdgeInsets.all(8),
                                 decoration: BoxDecoration(
                                   color: AppColors.promoGreen,
                                   borderRadius: BorderRadius.circular(8)
                                 ),
                                 child: Row(
                                   mainAxisSize: MainAxisSize.min,
                                   children: [
                                     const Icon(Icons.check_circle, color: AppColors.success, size: 20),
                                     const SizedBox(width: 8),
                                     Flexible(
                                       child: Text(
                                         _selectedLink ?? "File Selected: ${_selectedFile!.path.split('/').last}",
                                         style: AppTextStyles.label.copyWith(color: AppColors.success),
                                         overflow: TextOverflow.ellipsis,
                                       ),
                                     ),
                                   ],
                                 ),
                               ),
                             ),
              
                          const SizedBox(height: 40),
              
                           SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4DB6AC), 
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              onPressed: _isUploading ? null : _handleContinue,
                              child: _isUploading
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : Text(
                                      "Continue",
                                      style: AppTextStyles.button.copyWith(fontSize: 18),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            
            ],
        ),
      ),
    );
  }
}

 
 
class _UploadOptionCard extends StatelessWidget {
  final String icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _UploadOptionCard({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
       child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.promoGreen : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.success : Colors.transparent,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SizedBox(width: 60,height: 60,child: Image.asset(icon,)),

            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: AppTextStyles.body.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.textPrimary : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 