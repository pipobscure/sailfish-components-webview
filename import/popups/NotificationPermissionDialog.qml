/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this file,
 * You can obtain one at http://mozilla.org/MPL/2.0/. */

import QtQuick 2.0
import Sailfish.Silica 1.0

Dialog {
    id: dialog

    property alias privateBrowsing: permission.privateBrowsing
    property alias host: permission.host
    property alias rememberValue: permission.rememberValue

    property alias acceptText: permission.acceptText
    property alias cancelText: permission.cancelText
    property alias title: permission.title
    property alias preventDialogsVisible: permission.preventDialogsVisible
    property alias preventDialogsPrefillValue: permission.preventDialogsPrefillValue
    property alias preventDialogsValue: permission.preventDialogsValue

    // Same inputs and outputs as the location request.
    LocationPopupInterface {
        id: permission

        anchors.fill: parent
        rememberValue: remember.checked

        //: Allow the site to show notifications
        //% "Allow"
        acceptText: qsTrId("sailfish_components_webview_popups-he-accept_notifications")

        //: Deny the site to show notifications
        //% "Deny"
        cancelText: qsTrId("sailfish_components_webview_popups-he-deny_notifications")

        UserPromptUi {
            anchors.fill: parent
            dialog: dialog
            popupInterface: permission

            Column {
                width: parent.width
                spacing: Theme.paddingMedium

                Label {
                    x: Theme.horizontalPageMargin
                    width: parent.width - 2 * x

                    //: %1 is the site that wants to show notifications
                    //% "Allow %1 to show notifications?"
                    text: qsTrId("sailfish_components_webview_popups-la-notifications_request")
                                .arg(permission.host)

                    wrapMode: Text.WordWrap
                    color: Theme.highlightColor
                }

                TextSwitch {
                    id: remember

                    visible: !permission.privateBrowsing
                    checked: true
                    //: Remember decision for this site for later use
                    //% "Remember for this site"
                    text: qsTrId("sailfish_components_webview_popups-remember_for_site")
                }

                Label {
                    x: Theme.horizontalPageMargin
                    width: parent.width - 2 * x
                    visible: permission.privateBrowsing
                    wrapMode: Text.Wrap
                    color: Theme.highlightColor

                    //: Description label for user when private mode active (entered permissions are not saved)
                    //% "When in private browsing mode permissions choices are not stored"
                    text: qsTrId("sailfish_components_webview_popups-la-private_browsing_premission_description")
                }
            }
        }
    }
}
