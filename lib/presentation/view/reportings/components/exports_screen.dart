import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/utils/utils.dart';
import 'package:elios_app/core/widgets/custom_button.dart';
import 'package:elios_app/core/widgets/elios_container_layout.dart';
import 'package:elios_app/core/widgets/elios_png_asset.dart';
import 'package:elios_app/core/widgets/listing_table/listing_cell.dart';
import 'package:elios_app/core/widgets/listing_table/listing_column.dart';
import 'package:elios_app/core/widgets/listing_table/listing_row.dart';
import 'package:elios_app/core/widgets/listing_table/listing_table.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ExportsScreen extends StatelessWidget {
  const ExportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: EliosContainerLayout(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Download Exports",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff4A4A68),
                ),
              ),
              Gap(10),
              Expanded(
                  child: ListingTable(
                headerColor: Color(0xffFAFAFA),
                columns: [
                  ListingColumn(
                    title: Text(
                      "File name",
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      "Creation time",
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      "Type",
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      "Amount Of data",
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      "Completion time",
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      "State",
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      "Action",
                      style: headingStyle,
                    ),
                  ),
                ],
                rows: List.generate(2, (index) {
                  return ListingRow(
                    cells: [
                      ListingCell(
                          child: Text(
                        "Inverter History Report",
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                        "16/06/2025 12:58:42 (UTC+05:00)",
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                        "Inverter Report",
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                        "156",
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                        "16/06/2025 12:58:42 (UTC+05:00)",
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                        "Export complete",
                        style: cellStyle,
                      )),
                      ListingCell(
                        child: CustomButton(
                          title: "Download",
                          onTap: () {},
                          trailing: EliosPngAsset(
                            image: AppImages.arrowRight,
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ))
            ],
          )),
        ),
        Gap(10),
        Text(
          "The exported files are temporarily stored after they are generated and automatically deleted after three days.",
          style: cellStyle,
        ),
        Spacer(),
      ],
    );
  }
}
