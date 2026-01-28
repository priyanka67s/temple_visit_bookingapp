import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:temple_visit_booking_app/features/bookings/presentations/providers/booking_provider.dart';
import 'package:temple_visit_booking_app/features/bookings/presentations/screens/booking_summary_screen.dart';
import 'package:temple_visit_booking_app/features/shared/widgets/custom_button.dart';
import 'package:temple_visit_booking_app/features/bookings/data/models/visitor_model.dart';

class VisitorDetailsScreen extends StatefulWidget {
  const VisitorDetailsScreen({super.key});

  @override
  State<VisitorDetailsScreen> createState() => _VisitorDetailsScreenState();
}

class _VisitorDetailsScreenState extends State<VisitorDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<String> genderOptions = ['Male', 'Female', 'Other'];
  final List<String> idProofOptions = ['Aadhar', 'Passport', 'Driving License', 'Voter ID'];

  @override
  Widget build(BuildContext context) {
    final bookingProvider = Provider.of<BookingProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor Details'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Please fill details for ${bookingProvider.visitorCount} visitor${bookingProvider.visitorCount > 1 ? 's' : ''}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Visitor Forms
              ...List.generate(bookingProvider.visitorCount, (index) {
                final visitor = bookingProvider.visitors[index];
                return _buildVisitorForm(index, visitor, bookingProvider);
              }).expand((widget) => [widget, const SizedBox(height: 20)]),
              
              const SizedBox(height: 30),
              
              // Confirm Booking Button
              CustomButton(
                text: 'Confirm Booking',
                onPressed: () {
                   Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BookingSummaryScreen(),
                        ),
                      );
                  if (_formKey.currentState!.validate()) {
                    if (bookingProvider.validateVisitorDetails()) {
                     
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill all visitor details'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildVisitorForm(int index, VisitorModel visitor, BookingProvider provider) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Visitor ${index + 1}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 16),
            
            // Full Name
            TextFormField(
              initialValue: visitor.name,
              decoration: const InputDecoration(
                labelText: 'Full Name *',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter full name';
                }
                return null;
              },
              onChanged: (value) {
                final updatedVisitor = visitor.copyWith(name: value) as VisitorModel;
                provider.updateVisitor(index, updatedVisitor);
              },
            ),
            
            const SizedBox(height: 16),
            
            Row(
              children: [
                // Age
                Expanded(
                  child: TextFormField(
                    initialValue: visitor.age > 0 ? visitor.age.toString() : '',
                    decoration: const InputDecoration(
                      labelText: 'Age *',
                      prefixIcon: Icon(Icons.cake),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter age';
                      }
                      if (int.tryParse(value) == null || int.parse(value) <= 0) {
                        return 'Please enter valid age';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      final age = int.tryParse(value) ?? 0;
                      final updatedVisitor = visitor.copyWith(age: age) as VisitorModel;
                      provider.updateVisitor(index, updatedVisitor);
                    },
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Gender
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: visitor.gender,
                    decoration: const InputDecoration(
                      labelText: 'Gender *',
                      prefixIcon: Icon(Icons.transgender),
                      border: OutlineInputBorder(),
                    ),
                    items: genderOptions.map((gender) {
                      return DropdownMenuItem(
                        value: gender,
                        child: Text(gender),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        final updatedVisitor = visitor.copyWith(gender: value) as VisitorModel;
                        provider.updateVisitor(index, updatedVisitor);
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select gender';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            Row(
              children: [
                // ID Proof Type
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField<String>(
                    initialValue: visitor.idProofType,
                    decoration: const InputDecoration(
                      labelText: 'ID Proof Type *',
                      prefixIcon: Icon(Icons.badge),
                      border: OutlineInputBorder(),
                    ),
                    items: idProofOptions.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        final updatedVisitor = visitor.copyWith(idProofType: value) as VisitorModel;
                        provider.updateVisitor(index, updatedVisitor);
                      }
                    },
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // ID Number
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    initialValue: visitor.idNumber,
                    decoration: const InputDecoration(
                      labelText: 'ID Number *',
                      prefixIcon: Icon(Icons.numbers),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter ID number';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      final updatedVisitor = visitor.copyWith(idNumber: value) as VisitorModel;
                      provider.updateVisitor(index, updatedVisitor);
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Mobile Number
            TextFormField(
              initialValue: visitor.mobile,
              decoration: const InputDecoration(
                labelText: 'Mobile Number *',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter mobile number';
                }
                if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                  return 'Please enter valid 10-digit mobile number';
                }
                return null;
              },
              onChanged: (value) {
                final updatedVisitor = visitor.copyWith(mobile: value) as VisitorModel;
                provider.updateVisitor(index, updatedVisitor);
              },
            ),
          ],
        ),
      ),
    );
  }
}