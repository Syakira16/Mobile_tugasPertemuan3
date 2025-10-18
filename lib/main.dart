import 'package:flutter/material.dart';

void main() {
  runApp(const BMIKalkulator());
}

    class BMIKalkulator extends StatelessWidget {
      const BMIKalkulator({super.key});
	
    	  @override
        Widget build(BuildContext context) {
          return const MaterialApp(
            //MaterialApp buat headernya
          title: "Kalkulator BMI",  
          debugShowCheckedModeBanner: false, //buat menghilangkan tanda debug
          home: KalkulatorScreen(), //home buat manggil kalkulatorScreen
	      );
      }
    }

  class KalkulatorScreen extends StatefulWidget {
    //pake statefull itu buat ngeoperasiin
  	  const KalkulatorScreen({super.key});
  
  	  @override
  	    State<KalkulatorScreen> createState() => _KalkulatorScreenState();
      }

    class _KalkulatorScreenState extends State<KalkulatorScreen> {
      final _weightController = TextEditingController();
      final _heightController = TextEditingController();
      
      double? _bmiResult;
      String? groupValue = "Perempuan";
    
      //interpretasi yang menampung data
      String _bmiInterpretation = "Silahkan masukkan data anda!";

  	  void _calculateBMI() {
        final double weight = double.tryParse(_weightController.text) ?? 0;
        final double heightInCM = double.tryParse(_heightController.text) ?? 0;

        setState(() {
          if (weight > 0 && heightInCM > 0) {
            final double heightInM = heightInCM / 100;
            final double bmi = weight / (heightInM * heightInM);
            _bmiResult = bmi;

            if (groupValue == "perempuan") {
              if (bmi < 18.5) {
                _bmiInterpretation = "Kekurangan berat badan";
              } else if (bmi < 24) {
                _bmiInterpretation = "Berat badan ideal";
              } else if (bmi < 28) {
                _bmiInterpretation = "Kelebihan berat badan";
              } else {
                _bmiInterpretation = "Obesitas";
              }
            } else if (groupValue == "laki-laki") {
              if (bmi < 20) {
                _bmiInterpretation = "Kekurangan berat badan";
              } else if (bmi < 25) {
                _bmiInterpretation = "Berat badan ideal";
              } else if (bmi < 30) {
                _bmiInterpretation = "Kelebihan berat badan";
              } else {
                _bmiInterpretation = "Obesitas";
              }
            } else {
              _bmiInterpretation = "Pilih jenis kelamin terlebih dahulu";
            }
          } else {
            _bmiResult = null;
            _bmiInterpretation = "Masukkan berat dan tinggi dengan benar!";
          }
        });
      }

      void _buttonReset(){
        setState(() {
          _weightController.clear();
          _heightController.clear();
          _bmiResult = null;
          _bmiInterpretation = "Silahkan masukkan data anda!";
          groupValue = " ";
        });
      }

	  @override
      Widget build(BuildContext context) {
        return Scaffold(
        //wigdet scaffold buat tampilan di body
	      appBar: AppBar(
          title: Text("Kalkulator BMI"),
	        centerTitle: true, //biar tulisan kalkulator BMI nya ada di tengah
	        backgroundColor: const Color.fromARGB(255, 237, 75, 105),
	      ),

	      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
	        child: Column(
	          crossAxisAlignment: CrossAxisAlignment.center,
	          children: [
	            TextField(
	              controller: _weightController,
	              decoration: InputDecoration(
	                labelText: "Berat Badan (kg)",
	                icon: Icon(Icons.monitor_weight),
	                border: OutlineInputBorder(
	                  borderRadius: BorderRadius.circular(10),
	                ),
	              ),
	            ),
	
	            SizedBox(height: 20),
	
	            TextField(
	              controller: _heightController,
	              decoration: InputDecoration(
	                labelText: "Tinggi Badan (cm)",
	                icon: Icon(Icons.height),
	                border: OutlineInputBorder(
	                  borderRadius: BorderRadius.circular(10),
	                ),	              ),
	            ),
            
	            SizedBox(height: 10),	
              
              Center(
                child:
                Row(children: [
                Text("Perempuan"),
                Radio(
                value: "perempuan",
                // ignore: deprecated_member_use
                groupValue: groupValue,
                // ignore: deprecated_member_use
                onChanged: (value) {
                  setState(() {
                    groupValue = value!;
                  });
                },
                ),

                Text("Laki-Laki"),
                Radio(
                value: "laki-laki",
                // ignore: deprecated_member_use
                groupValue: groupValue,
                // ignore: deprecated_member_use
                onChanged: (value) {
                  setState(() {
                    groupValue = value!;
                  });
                },
                ),
              ],
              ),
              ),
              
              SizedBox(height: 30),	

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _calculateBMI,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      backgroundColor: Colors.pinkAccent,
                    ),
                    child:
                    Text(
                      "Hitung BMI", 
                      style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
              
                  ElevatedButton(
                    onPressed: _buttonReset,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      backgroundColor: Colors.grey,
                    ),
                    child: 
                    Text(
                      "Reset BMI",
                      style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ],
              ),

	            SizedBox(height: 60),
	            Text("Hasil Perhitungan", 
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
	
	            SizedBox(height: 16),
	            Container(
                width: 350,
	              padding: EdgeInsets.all(16),
	              decoration: BoxDecoration(
	                color: const Color.fromARGB(255, 229, 123, 153),
	                borderRadius: BorderRadius.circular(50),
	              ),
	              child: Column(
	                children: [
	                  Text(
	                    _bmiResult?.toStringAsFixed(1)?? '--', //konversi hasil dari bmiresult ke string karena tidak bisa menampung hasil yang berupa int
	                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black),
	                    textAlign: TextAlign.center,
	                  ), 
	                  SizedBox(height: 8),
	                  Text(
	                    _bmiInterpretation,
	                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
	                    textAlign: TextAlign.center,
	                  ),
                     SizedBox(height: 8),
	                ],
	              ),
	            ),
	          ],
	        ),
	      ),
	    );
	  }
	}

