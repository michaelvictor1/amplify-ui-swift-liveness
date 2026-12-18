//
// Copyright Amazon.com Inc. or its affiliates.
// All Rights Reserved.
//
// SPDX-License-Identifier: Apache-2.0
//

import SwiftUI

/// Matches the light Create Account progress bar on the white camera surround, at 140×10.
struct ProgressBarView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let percentage: Double

    private let trackWidth: CGFloat = 140
    private let trackHeight: CGFloat = 10 // STEP_PROGRESS_TRACK_HEIGHT
    private let fillColor = Color.hex("#101828") // text.primary (gray.900)
    private let trackColor = Color.hex("#E4E7EC") // bg.quaternary (gray.200)

    var body: some View {
        ZStack(alignment: .leading) {
            Capsule()
                .fill(trackColor)
                .frame(width: trackWidth, height: trackHeight)
            Capsule()
                .fill(fillColor)
                .frame(width: trackWidth * clamped, height: trackHeight)
                .animation(reduceMotion ? nil : .easeOut(duration: 0.4), value: percentage)
        }
        .frame(maxWidth: .infinity)
        .accessibilityHidden(true)
    }

    private var clamped: CGFloat {
        CGFloat(min(max(percentage, 0), 1))
    }
}
