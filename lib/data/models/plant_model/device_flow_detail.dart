
class DeviceFlowDetailModel {
    double? pv;
    String? grid;
    String? battery;
    String? generator;
    String? loadConsumed;

    DeviceFlowDetailModel({
        this.pv,
        this.grid,
        this.battery,
        this.generator,
        this.loadConsumed,
    });

    factory DeviceFlowDetailModel.fromJson(Map<String, dynamic> json) => DeviceFlowDetailModel(
        pv: json["PV"]?.toDouble(),
        grid: json["Grid"],
        battery: json["Battery"],
        generator: json["Generator"],
        loadConsumed: json["LoadConsumed"],
    );

    Map<String, dynamic> toJson() => {
        "PV": pv,
        "Grid": grid,
        "Battery": battery,
        "Generator": generator,
        "LoadConsumed": loadConsumed,
    };
}
