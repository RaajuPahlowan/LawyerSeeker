//
//  RoundedCorner.swift
//  Lawyer Seeker
//
//  Lets a view round only specific corners — used for the navy hero
//  header on Home, which is squared off at the top and rounded at
//  the bottom.
//

import SwiftUI

struct RoundedCorner: Shape {
    var radius: CGFloat = 25
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
