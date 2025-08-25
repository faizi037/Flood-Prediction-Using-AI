// lib/flood_prediction_screen.dart
import 'package:myfyp/views/widgets/customAppBar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/floodPredictionCOntroller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FloodPredictionScreen extends StatelessWidget {
  final FloodPredictionController floodPredictionController = Get.put(FloodPredictionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flood Prediction'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: ListView(
                children: [
                  _buildTextField(
                    floodPredictionController.yearController,
                    label: 'Year',
                    hint: 'Enter year (e.g., 2023)',
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateYear(value),
                  ),
                  SizedBox(height: 15),
                  _buildTextField(
                    floodPredictionController.monthController,
                    label: 'Month',
                    hint: 'Enter month (1-12)',
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateMonth(value),
                  ),
                  SizedBox(height: 15),
                  _buildTextField(
                    floodPredictionController.rainfallController,
                    label: 'Rainfall',
                    hint: 'Enter rainfall in mm',
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateNumericField(value, 'Rainfall'),
                  ),
                  SizedBox(height: 15),
                  _buildTextField(
                    floodPredictionController.humidityController,
                    label: 'Relative Humidity',
                    hint: 'Enter relative humidity (%)',
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateNumericField(value, 'Relative Humidity'),
                  ),
                  SizedBox(height: 15),
                  _buildTextField(
                    floodPredictionController.windSpeedController,
                    label: 'Wind Speed',
                    hint: 'Enter wind speed (km/h)',
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateNumericField(value, 'Wind Speed'),
                  ),
                  SizedBox(height: 15),
                  _buildTextField(
                    floodPredictionController.cloudCoverageController,
                    label: 'Cloud Coverage',
                    hint: 'Enter cloud coverage (%)',
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateNumericField(value, 'Cloud Coverage'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Obx(() => ElevatedButton(
              onPressed: floodPredictionController.isButtonEnabled.value && !floodPredictionController.isLoading.value
                  ? floodPredictionController.getPrediction
                  : null,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                textStyle: TextStyle(fontSize: 18),
                backgroundColor: Colors.blueAccent,
                disabledBackgroundColor: Colors.grey,
              ),
              child: floodPredictionController.isLoading.value
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text('Get Prediction'),
            )),

            // Obx(() => ElevatedButton(
            //   onPressed: floodPredictionController.areAllFieldsFilled() && !floodPredictionController.isLoading.value
            //       ? floodPredictionController.getPrediction
            //       : null,
            //   style: ElevatedButton.styleFrom(
            //     padding: EdgeInsets.symmetric(vertical: 16),
            //     textStyle: TextStyle(fontSize: 18),
            //     backgroundColor: Colors.blueAccent,
            //     disabledBackgroundColor: Colors.grey,
            //   ),
            //   child: floodPredictionController.isLoading.value
            //       ? CircularProgressIndicator(color: Colors.white)
            //       : Text('Get Prediction'),
            // )),
            SizedBox(height: 20),
            Obx(() => Visibility(
              visible: floodPredictionController.predictionResult.value.isNotEmpty,
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Text(
                  'Prediction: ${floodPredictionController.predictionResult.value}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller,
      {required String label,
        required String hint,
        required TextInputType keyboardType,
        required String? Function(String?) validator}) {
    return Obx(() {
      String? errorText = floodPredictionController.errorMessages[label];
      return TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(),
          errorText: errorText,
        ),
        onChanged: (value) => floodPredictionController.validateField(label, value, validator),
      );
    });
  }

  String? _validateYear(String? value) {
    if (value == null || value.isEmpty) return 'Year is required';
    final year = int.tryParse(value);
    if (year == null || year < 1900 ) {
      return 'Enter a valid year';
    }
    return null;
  }

  String? _validateMonth(String? value) {
    if (value == null || value.isEmpty) return 'Month is required';
    final month = int.tryParse(value);
    if (month == null || month < 1 || month > 12) {
      return 'Enter a valid month (1-12)';
    }
    return null;
  }

  String? _validateNumericField(String? value, String fieldName) {
    if (value == null || value.isEmpty) return '$fieldName is required';
    if (double.tryParse(value) == null) return 'Enter a valid number for $fieldName';
    return null;
  }
}


// class FloodPredictionScreen extends StatelessWidget {
//   final FloodPredictionController controller = Get.put(FloodPredictionController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Flood Prediction'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: <Widget>[
//             TextField(
//               controller: controller.yearController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Year'),
//             ),
//             TextField(
//               controller: controller.monthController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Month'),
//             ),
//             TextField(
//               controller: controller.rainfallController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Rainfall'),
//             ),
//             TextField(
//               controller: controller.humidityController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Relative Humidity'),
//             ),
//             TextField(
//               controller: controller.windSpeedController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Wind Speed'),
//             ),
//             TextField(
//               controller: controller.cloudCoverageController,
//               keyboardType: TextInputType.number,
//               decoration: InputDecoration(labelText: 'Cloud Coverage'),
//             ),
//             SizedBox(height: 20),
//             Obx(() => controller.isLoading.value
//                 ? CircularProgressIndicator()
//                 : ElevatedButton(
//               onPressed: controller.getPrediction,
//               child: Text('Get Prediction'),
//             )),
//             SizedBox(height: 20),
//             Obx(() => Text(
//               'Prediction: ${controller.predictionResult.value}',
//               style: TextStyle(fontSize: 18),
//             )),
//           ],
//         ),
//       ),
//     );
//   }
// }

