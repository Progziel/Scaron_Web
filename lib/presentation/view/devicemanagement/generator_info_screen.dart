import 'package:elios_app/presentation/view/devicemanagement/components/generatortabbarview.dart';
import 'package:elios_app/presentation/view/devicemanagement/components/generatortabbdar.dart';
import 'package:flutter/material.dart';
import '../../../core/widgets/elios_responsiveness.dart';

class GeneratorinfoScreen extends StatefulWidget {
  final String goodsId;
  final String email;
  const GeneratorinfoScreen({super.key, required this.goodsId, required this.email});

  @override
  State<GeneratorinfoScreen> createState() => _GeneratorinfoScreenState();
}

class _GeneratorinfoScreenState extends State<GeneratorinfoScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 1, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return EliosResponsiveness(
      mobile: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Generatortabbdar(tabController: tabController),
          Expanded(child: Generatortabbarview(tabController: tabController, goodsId: widget.goodsId, email: widget.email,)),
        ],
      ),
      desktop: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Generatortabbdar(tabController: tabController),
          Expanded(child: Generatortabbarview(tabController: tabController, goodsId: widget.goodsId, email:widget.email,)),
        ],
      ),
    );
  }
}
