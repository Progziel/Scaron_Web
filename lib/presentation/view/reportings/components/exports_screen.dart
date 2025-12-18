import 'package:elios_app/core/styles/app_images.dart';
import 'package:elios_app/core/translation/string_keys.dart';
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
                StringKeys.downloadExportsText,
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
                      StringKeys.fileName,
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                         StringKeys.creationTime,
                     
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                    StringKeys.type,
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                    StringKeys.amountOfData,
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                      StringKeys.completionTime,
                      
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                       StringKeys.state,
    
                      style: headingStyle,
                    ),
                  ),
                  ListingColumn(
                    title: Text(
                       StringKeys.actionsText,
                      style: headingStyle,
                    ),
                  ),
                ],
                rows: List.generate(2, (index) {
                  return ListingRow(
                    cells: [
                      ListingCell(
                          child: Text(
                             StringKeys.inverterHistoryText,
                      
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                        "16/06/2025 12:58:42 (UTC+05:00)",
                        style: cellStyle,
                      )),
                      ListingCell(
                          child: Text(
                            StringKeys.inverterReportText,
                      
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
                        StringKeys.inverterReportText,
                        style: cellStyle,
                      )),
                      ListingCell(
                        child: CustomButton(
                          title: StringKeys.download,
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
         StringKeys.downloadSubText,
          style: cellStyle,
        ),
        Spacer(),
      ],
    );
  }
}
