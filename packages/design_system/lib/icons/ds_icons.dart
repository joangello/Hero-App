// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import '../components/components.dart';
import '../generated/assets.gen.dart';

/// Defines the icons for the DS Components Kit.
///
/// This class provides a collection of icon constants used throughout the
/// application.
///
/// Example:
/// ```dart
/// DSSvgIcon(
///   DSVGIconData.arrowRight,
///   color: Colors.blue,
/// )
/// ```
///
/// See also:
///
///  * [DSSvgIconData], which is used to define the actual svg icon data
///  * [DSSvgIcon], which is used to display these icons
abstract class DSIcons {
  /// Arrow pointing down in a triangle shape, filled style.
  static DSSvgIconData arrowTriangleDownFilled = DSSvgIconData(
    Assets.icons.arrowTriangleDownFilled.path,
  );

  /// Arrow pointing up in a triangle shape, filled style.
  static DSSvgIconData arrowTriangleUpFilled = DSSvgIconData(
    Assets.icons.arrowTriangleUpFilled.path,
  );

  /// Arrow up and down.
  static DSSvgIconData arrowUpDown = DSSvgIconData(
    Assets.icons.arrowUpDown.path,
  );

  /// Workflow automation icon, represents automated processes.
  static DSSvgIconData automationWorkflow = DSSvgIconData(
    Assets.icons.automationWorkflow.path,
  );

  /// Back navigation arrow icon.
  static DSSvgIconData back = DSSvgIconData(Assets.icons.back.path);

  /// Shopping bag icon, represents retail or shopping features.
  static DSSvgIconData bag = DSSvgIconData(Assets.icons.bag.path);

  /// Bookmark icon, used for saving or marking items.
  static DSSvgIconData bookmark = DSSvgIconData(Assets.icons.bookmark.path);

  /// Building icon.
  static DSSvgIconData building = DSSvgIconData(Assets.icons.building.path);

  /// Building filled icon.
  static DSSvgIconData buildingFilled = DSSvgIconData(
    Assets.icons.buildingFilled.path,
  );

  /// Calendar icon, used for date-related features.
  static DSSvgIconData calendar = DSSvgIconData(Assets.icons.calendar.path);

  /// Line chart icon, represents data visualization.
  static DSSvgIconData chartLine = DSSvgIconData(Assets.icons.chartLine.path);

  /// Outline style chat bubble icon.
  static DSSvgIconData chatBubbleOutline = DSSvgIconData(
    Assets.icons.chatBubbleOutline.path,
  );

  /// Checkmark icon, indicates completion or success.
  static DSSvgIconData check = DSSvgIconData(Assets.icons.check.path);

  /// Checkmark in a circle icon, indicates completion or success.
  static DSSvgIconData checkMarkCircle = DSSvgIconData(
    Assets.icons.checkMarkCircle.path,
  );

  /// Alternative checkmark in circle icon.
  static DSSvgIconData checkmarkCircle = DSSvgIconData(
    Assets.icons.checkmarkCircle.path,
  );

  /// Chevron pointing downward icon.
  static DSSvgIconData chevronDown = DSSvgIconData(
    Assets.icons.chevronDown.path,
  );

  /// Chevron pointing upward icon.
  static DSSvgIconData chevronUp = DSSvgIconData(Assets.icons.chevronUp.path);

  /// Circular progress indicator icon.
  static DSSvgIconData circularProgress = DSSvgIconData(
    Assets.icons.circularProgress.path,
  );

  /// Clock icon, represents time-related features.
  static DSSvgIconData clock = DSSvgIconData(Assets.icons.clock.path);

  /// Comments or chat icon, represents communication features.
  static DSSvgIconData comments = DSSvgIconData(Assets.icons.comments.path);

  /// Delete icon, displayed next to the title "delete"
  /// to indicate a removal action.
  static DSSvgIconData delete = DSSvgIconData(Assets.icons.delete.path);

  /// Single document icon.
  static DSSvgIconData document = DSSvgIconData(Assets.icons.document.path);

  /// Stacked documents icon, represents copying or multiple items.
  static DSSvgIconData documentOnDocument = DSSvgIconData(
    Assets.icons.documentOnDocument.path,
  );

  /// Dollar sign icon, represents monetary values.
  static DSSvgIconData dollarSign = DSSvgIconData(Assets.icons.dollarSign.path);

  /// Dollar sign in a circle icon.
  static DSSvgIconData dollarSignCircle = DSSvgIconData(
    Assets.icons.dollarSignCircle.path,
  );

  /// Double vertical ellipsis icon, represents more options.
  static DSSvgIconData doubleEllipsisVertical = DSSvgIconData(
    Assets.icons.doubleEllipsisVertical.path,
  );

  /// Edit or pencil icon, represents editing functionality.
  static DSSvgIconData edit = DSSvgIconData(Assets.icons.edit.path);

  /// Horizontal ellipsis icon, represents more options.
  static DSSvgIconData ellipsisHorizontal = DSSvgIconData(
    Assets.icons.ellipsisHorizontal.path,
  );

  /// Vertical ellipsis icon, represents more options.
  static DSSvgIconData ellipsisVertical = DSSvgIconData(
    Assets.icons.ellipsisVertical.path,
  );

  /// Envelope icon, represents email or messages.
  static DSSvgIconData envelope = DSSvgIconData(Assets.icons.envelope.path);

  /// Exclamation mark in octagon, represents warnings.
  static DSSvgIconData exclamationMarkOctagon = DSSvgIconData(
    Assets.icons.exclamationMarkOctagon.path,
  );

  /// Expand icon, represents expandable content.
  static DSSvgIconData expand = DSSvgIconData(Assets.icons.expand.path);

  /// External link icon, indicates links opening in new window.
  static DSSvgIconData externalLink = DSSvgIconData(
    Assets.icons.externalLink.path,
  );

  /// Eye icon, represents visibility.
  static DSSvgIconData eye = DSSvgIconData(Assets.icons.eye.path);

  /// Slashed eye icon, represents hidden visibility.
  static DSSvgIconData eyeSlash = DSSvgIconData(Assets.icons.eyeSlash.path);

  /// Gear or settings icon.
  static DSSvgIconData gear = DSSvgIconData(Assets.icons.gear.path);

  /// Thumbs up hand icon, represents approval.
  static DSSvgIconData handThumbsup = DSSvgIconData(
    Assets.icons.handThumbsup.path,
  );

  /// Home icon, represents main or home navigation.
  static DSSvgIconData home = DSSvgIconData(Assets.icons.home.path);

  /// Information icon in a circle.
  static DSSvgIconData infoCircle = DSSvgIconData(Assets.icons.infoCircle.path);

  /// Link icon, represents URL or connections.
  static DSSvgIconData link = DSSvgIconData(Assets.icons.link.path);

  /// Lock icon, represents security features.
  static DSSvgIconData lock = DSSvgIconData(Assets.icons.lock.path);

  /// Logout icon, represents signing out.
  static DSSvgIconData logout = DSSvgIconData(Assets.icons.logout.path);

  /// Location marker icon.
  static DSSvgIconData marker = DSSvgIconData(Assets.icons.marker.path);

  /// Menu or hamburger icon.
  static DSSvgIconData menu = DSSvgIconData(Assets.icons.menu.path);

  /// Minus or subtract icon.
  static DSSvgIconData minus = DSSvgIconData(Assets.icons.minus.path);

  /// Minus sign in a circle icon.
  static DSSvgIconData minusCircle = DSSvgIconData(
    Assets.icons.minusCircle.path,
  );

  /// Network or connection icon.
  static DSSvgIconData network = DSSvgIconData(Assets.icons.network.path);

  /// Next or forward navigation icon.
  static DSSvgIconData next = DSSvgIconData(Assets.icons.next.path);

  /// Notification or bell icon.
  static DSSvgIconData notification = DSSvgIconData(
    Assets.icons.notification.path,
  );

  /// Alternative person icon.
  static DSSvgIconData person2 = DSSvgIconData(Assets.icons.person2.path);

  /// Person with badge and plus icon, represents adding users.
  static DSSvgIconData personBadgePlus = DSSvgIconData(
    Assets.icons.personBadgePlus.path,
  );

  /// Person icon in a circle.
  static DSSvgIconData personCircle = DSSvgIconData(
    Assets.icons.personCircle.path,
  );

  /// Phone icon, represents contact information.
  static DSSvgIconData phone = DSSvgIconData(Assets.icons.phone.path);

  /// Picture or image icon.
  static DSSvgIconData picture = DSSvgIconData(Assets.icons.picture.path);

  /// Play button in circle icon.
  static DSSvgIconData playCircle = DSSvgIconData(Assets.icons.playCircle.path);

  /// Play button in rectangle icon.
  static DSSvgIconData playRectangle = DSSvgIconData(
    Assets.icons.playRectangle.path,
  );

  /// Plus or add icon.
  static DSSvgIconData plus = DSSvgIconData(Assets.icons.plus.path);

  /// Plus sign in a circle icon.
  static DSSvgIconData plusCircle = DSSvgIconData(Assets.icons.plusCircle.path);

  /// Question mark in circle icon, represents help.
  static DSSvgIconData questionMarkCircle = DSSvgIconData(
    Assets.icons.questionMarkCircle.path,
  );

  /// Reload or refresh icon.
  static DSSvgIconData reload = DSSvgIconData(Assets.icons.reload.path);

  /// Search or magnifying glass icon.
  static DSSvgIconData search = DSSvgIconData(Assets.icons.search.path);

  /// Transaction icon.
  static DSSvgIconData transaction = DSSvgIconData(
    Assets.icons.transaction.path,
  );

  /// Trash or delete icon.
  static DSSvgIconData trash = DSSvgIconData(Assets.icons.trash.path);

  /// Tree structure icon, represents process flows.
  static DSSvgIconData treeStructure = DSSvgIconData(
    Assets.icons.treeStructure.path,
  );

  /// Tree structure filled icon, represents process flows.
  static DSSvgIconData treeStructureFilled = DSSvgIconData(
    Assets.icons.treeStructureFilled.path,
  );

  /// Tune or adjust icon.
  static DSSvgIconData tune = DSSvgIconData(Assets.icons.tune.path);

  /// Workflow icon, represents process flows.
  static DSSvgIconData workflow = DSSvgIconData(Assets.icons.workflow.path);

  /// X mark or close icon.
  static DSSvgIconData xMark = DSSvgIconData(Assets.icons.xMark.path);

  /// X mark in circle icon, represents closing or cancellation.
  static DSSvgIconData xMarkCircle = DSSvgIconData(
    Assets.icons.xmarkCircle.path,
  );
}
