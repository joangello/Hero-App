// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';
import 'package:utility/utility.dart';

import '../../../extensions/extensions.dart';
import '../../../l10n/l10n.dart';
import '../../components.dart';
import '../country/country.dart';

/// {@template country_search_view}
/// A searchable view that displays a list of countries for user selection.
///
/// The [CountrySearchView] presents a column with a close button,
/// a search input, and a scrollable list of country options. When a
/// country is selected, the [onValueChanged] callback is triggered
/// with the selected [Country] instance.
///
/// This widget is commonly used in phone number entry or form flows
/// where the user must select a country for dialing or localization.
/// {@endtemplate}
class CountrySearchView extends StatefulWidget {
  //#region Initializer

  /// {@macro country_search_view}
  const CountrySearchView({required this.onValueChanged, super.key});

  //#endregion

  //#region Properties

  /// Callback triggered when a country is selected.
  final ValueChanged<Country?>? onValueChanged;

  //#endregion

  //#region Overriden methods

  @override
  State createState() => _CountrySearchViewState();

  //#endregion
}

class _CountrySearchViewState extends State<CountrySearchView> {
  //#region Properties

  List<Country> _countries = Country.all();

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: theme.spacingTheme.lg,
      children: [
        IconButton(
          onPressed: context.navigator.pop,
          icon: const Icon(Icons.close),
        ),
        _Header(onChanged: _onChanged),
        Expanded(
          child: ListView.separated(
            itemCount: _countries.length,
            padding: EdgeInsets.symmetric(
              horizontal: theme.spacingTheme.lg,
              vertical: theme.spacingTheme.xxlg,
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  widget.onValueChanged?.call(_countries[index]);
                  Navigator.pop(context);
                },
                child: _CountryListTile(country: _countries[index]),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return const Divider();
            },
          ),
        ),
      ],
    );
  }

  //#endregion

  //#region Private methods

  void _onChanged(String text) {
    setState(() {
      _countries = text.isNotEmpty
          ? _countries.where((country) {
              return country.name.toLowerCase().contains(text.toLowerCase());
            }).toList()
          : Country.all();
    });
  }

  //#endregion
}

class _CountryListTile extends StatelessWidget {
  //#region Initializer

  const _CountryListTile({required this.country});

  //#endregion

  final Country country;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Padding(
      padding: EdgeInsets.all(theme.spacingTheme.lg),
      child: Row(
        spacing: theme.spacingTheme.sm,
        children: [
          Image.asset(
            'assets/flags/${country.code.toLowerCase()}.png',
            package: 'design_system',
            height: theme.sizeTheme.lg,
            width: theme.sizeTheme.lg,
          ),
          Expanded(
            child: Text(
              '${country.dialCode} ${country.name}',
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.dsColorScheme.primaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //#endregion
}

class _Header extends StatelessWidget {
  //#region Initializer

  const _Header({required this.onChanged});

  //#endregion

  final ValueChanged<String>? onChanged;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: theme.spacingTheme.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: theme.spacingTheme.xlg,
        children: [
          Text(
            context.l10n.selectACountry,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.dsColorScheme.primaryTextColor,
            ),
          ),
          DSTextField(
            onChanged: onChanged,
            textInputAction: TextInputAction.done,
            inputDecoration: InputDecoration(
              hintText: context.l10n.search,
              prefix: const Icon(Icons.search),
            ),
          ),
        ],
      ),
    );
  }

  //#endregion
}
