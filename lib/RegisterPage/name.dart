import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sleepy_pandas/homepage.dart';

class NamePage extends StatefulWidget {
  const NamePage({super.key});

  @override
  State<NamePage> createState() => _NamePageState();
}
//ALFYO SANJAYA - 4182301036 :D
class _NamePageState extends State<NamePage> {
  int currentStep = 0;
//ALFYO SANJAYA - 4182301036 :D
  final nameController = TextEditingController();
  String? gender;
  DateTime? birthDate;
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  void _showAlert(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: const Color(0xFF2A2C52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Peringatan",
                  style: GoogleFonts.urbanist(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: GoogleFonts.urbanist(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "OK",
                      style: GoogleFonts.urbanist(
                        color: const Color(0xFF00B9B9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showConfirmation() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: const Color(0xFF2A2C52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Konfirmasi Data",
                style: GoogleFonts.urbanist(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Nama: ${nameController.text}\n"
                "Gender: $gender\n"
                "Tanggal Lahir: ${birthDate != null ? "${birthDate!.day}/${birthDate!.month}/${birthDate!.year}" : '-'}\n"
                "Tinggi: ${heightController.text} cm\n"
                "Berat: ${weightController.text} kg",
                style: GoogleFonts.urbanist(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "Kembali",
                      style: GoogleFonts.urbanist(color: Colors.white70),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                      // TODO: arahkan ke halaman utama
                    },
                    child: Text(
                      "Selesai",
                      style: GoogleFonts.urbanist(
                        color: const Color(0xFF00B9B9),
                        fontWeight: FontWeight.w600,
                      ),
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

  void nextStep() {
    if (currentStep == 0 && nameController.text.trim().isEmpty) {
      _showAlert("Harap isi nama kamu terlebih dahulu!");
      return;
    }
    if (currentStep == 1 && gender == null) {
      _showAlert("Pilih gender terlebih dahulu!");
      return;
    }
    if (currentStep == 2 && birthDate == null) {
      _showAlert("Pilih tanggal lahir kamu!");
      return;
    }
    if (currentStep == 3 && heightController.text.trim().isEmpty) {
      _showAlert("Isi tinggi badan kamu!");
      return;
    }
    if (currentStep == 4 && weightController.text.trim().isEmpty) {
      _showAlert("Isi berat badan kamu!");
      return;
    }

    setState(() {
      if (currentStep < 4) {
        currentStep++;
      } else {
        _showConfirmation();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final steps = [
      _buildNameStep(),
      _buildGenderStep(),
      _buildBirthStep(),
      _buildHeightStep(),
      _buildWeightStep(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF20223F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.1, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: steps[currentStep],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF009090),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    currentStep < 4
                        ? "Lanjut"
                        : "Konfirmasi",
                    style: GoogleFonts.urbanist(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNameStep() {
    return Column(
      key: const ValueKey(0),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Selamat datang di Sleepy Panda!",
          style: GoogleFonts.urbanist(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Kita kenalan dulu yuk! Siapa nama kamu?",
          style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 40),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF2A2C52),
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: nameController,
            style: GoogleFonts.urbanist(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: "Nama kamu...",
              hintStyle: GoogleFonts.urbanist(color: Colors.white38),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderStep() {
    return Column(
      key: const ValueKey(1),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Hi ${nameController.text}!",
          style: GoogleFonts.urbanist(color: Colors.white, fontSize: 18),
        ),
        const SizedBox(height: 8),
        Text(
          "Pilih gender kamu agar kami bisa mengenal kamu lebih baik.",
          style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 40),
        _genderButton("Wanita", Icons.female),
        const SizedBox(height: 16),
        _genderButton("Pria", Icons.male),
      ],
    );
  }

  Widget _buildBirthStep() {
    return Column(
      key: const ValueKey(2),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Terima kasih!",
          style: GoogleFonts.urbanist(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Sekarang, kapan tanggal lahir kamu?",
          style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 40),
        GestureDetector(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime(2000, 1, 1),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) setState(() => birthDate = picked);
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2C52),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  birthDate == null
                      ? "Pilih tanggal lahir"
                      : "${birthDate!.day.toString().padLeft(2, '0')} / "
                            "${birthDate!.month.toString().padLeft(2, '0')} / "
                            "${birthDate!.year}",
                  style: GoogleFonts.urbanist(
                    color: birthDate == null ? Colors.white38 : Colors.white,
                    fontSize: 16,
                  ),
                ),
                const Icon(
                  Icons.calendar_today_rounded,
                  color: Colors.white54,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeightStep() {
    return Column(
      key: const ValueKey(3),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Selanjutnya,",
          style: GoogleFonts.urbanist(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Berapa tinggi badanmu?",
          style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 40),
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 280,
            child: _inputField(heightController, "Cm"),
          ),
        ),
      ],
    );
  }

  Widget _buildWeightStep() {
    return Column(
      key: const ValueKey(4),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Terakhir,",
          style: GoogleFonts.urbanist(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Berapa berat badanmu?",
          style: GoogleFonts.urbanist(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 40),
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 280,
            child: _inputField(weightController, "Kg"),
          ),
        ),
      ],
    );
  }

  Widget _genderButton(String label, IconData icon) {
    final selected = gender == label;
    return GestureDetector(
      onTap: () => setState(() => gender = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF009090) : const Color(0xFF2A2C52),
          borderRadius: BorderRadius.circular(12),
          border: selected
              ? Border.all(color: Colors.cyanAccent, width: 1.5)
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.urbanist(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField(TextEditingController controller, String suffix) {
    return Container(
      width: 160,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2C52),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(border: InputBorder.none),
            ),
          ),
          Text(suffix, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}


//ALFYO SANJAYA - 4182301036 :D