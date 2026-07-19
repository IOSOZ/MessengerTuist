//
//  Theme.swift
//  DesignSystem
//
//  Created by Олег Зуев on 01.07.2026.
//

import SwiftUI

public struct Theme: Sendable {
    public var colors: Palette
    public var typography: Typography
    public var icons: Icon

    public init(colors: Palette, typography: Typography, icons: Icon) {
        self.colors = colors
        self.typography = typography
        self.icons = icons
    }
}

// MARK: - Colors
public extension Theme {
    
    struct Palette: Sendable {
        public struct Highlight: Sendable {
            public var darkest: Color
            public var dark: Color
            public var medium: Color
            public var light: Color
            public var lightest: Color
            public init(darkest: Color, dark: Color, medium: Color, light: Color, lightest: Color) {
                self.darkest = darkest
                self.dark = dark
                self.medium = medium
                self.light = light
                self.lightest = lightest
            }
        }

        public struct NeutralLight: Sendable {
            public var darkest: Color
            public var dark: Color
            public var medium: Color
            public var light: Color
            public var lightest: Color
            public init(darkest: Color, dark: Color, medium: Color, light: Color, lightest: Color) {
                self.darkest = darkest
                self.dark = dark
                self.medium = medium
                self.light = light
                self.lightest = lightest
            }
        }

        public struct NeutralDark: Sendable {
            public var darkest: Color
            public var dark: Color
            public var medium: Color
            public var light: Color
            public var lightest: Color
            public init(darkest: Color, dark: Color, medium: Color, light: Color, lightest: Color) {
                self.darkest = darkest
                self.dark = dark
                self.medium = medium
                self.light = light
                self.lightest = lightest
            }
        }

        public struct Support: Sendable {
            public var successDark: Color
            public var successMedium: Color
            public var successLight: Color
            public var warningDarkest: Color
            public var warningDark: Color
            public var warningMedium: Color
            public var errorDarkest: Color
            public var errorDark: Color
            public var errorMedium: Color
            public init(
                successDark: Color,
                successMedium: Color,
                successLight: Color,
                warningDarkest: Color,
                warningDark: Color,
                warningMedium: Color,
                errorDarkest: Color,
                errorDark: Color,
                errorMedium: Color
            ) {
                self.successDark = successDark
                self.successMedium = successMedium
                self.successLight = successLight
                self.warningDarkest = warningDarkest
                self.warningDark = warningDark
                self.warningMedium = warningMedium
                self.errorDarkest = errorDarkest
                self.errorDark = errorDark
                self.errorMedium = errorMedium
            }
        }

        public var highlight: Highlight
        public var neutralLight: NeutralLight
        public var neutralDark: NeutralDark
        public var status: Support

        public init(
            highlight: Highlight,
            neutralLight: NeutralLight,
            neutralDark: NeutralDark,
            status: Support
        ) {
            self.highlight = highlight
            self.neutralLight = neutralLight
            self.neutralDark = neutralDark
            self.status = status
        }
    }
}

// MARK: - Typography
public extension Theme {
    struct Typography: Sendable {
        public var h1: Font
        public var h2: Font
        public var h3: Font
        public var h4: Font
        public var h5: Font

        public var bodyL: Font
        public var bodyM: Font
        public var bodyS: Font
        public var caption: Font

        public var buttonL: Font
        public var buttonM: Font
        public var buttonS: Font

        public init(
            h1: Font, h2: Font, h3: Font, h4: Font, h5: Font,
            bodyL: Font, bodyM: Font, bodyS: Font,
            caption: Font,
            buttonL: Font, buttonM: Font, buttonS: Font
        ) {
            self.h1 = h1
            self.h2 = h2
            self.h3 = h3
            self.h4 = h4
            self.h5 = h5
            self.bodyL = bodyL
            self.bodyM = bodyM
            self.bodyS = bodyS
            self.caption = caption
            self.buttonL = buttonL
            self.buttonM = buttonM
            self.buttonS = buttonS
        }
    }
}

// MARK: - Icons
public extension Theme {
    struct Icon: Sendable {
        public var add: Image
        public var apple: Image
        public var arrowDown: Image
        public var arrowLeft: Image
        public var arrowUp: Image
        public var arrowRight: Image
        public var camera: Image
        public var categories: Image
        public var chat: Image
        public var check: Image
        public var close: Image
        public var create: Image
        public var delete: Image
        public var edit: Image
        public var energy: Image
        public var explore: Image
        public var eyeInvisible: Image
        public var eyeVisible: Image
        public var facebook: Image
        public var filter: Image
        public var google: Image
        public var hamburgerMenu: Image
        public var heartFilled: Image
        public var heartOutlined: Image
        public var image: Image
        public var inbox: Image
        public var info: Image
        public var linkedIn: Image
        public var minus: Image
        public var placeholder: Image
        public var play: Image
        public var profile: Image
        public var search: Image
        public var send: Image
        public var settings: Image
        public var shoppingBagFilled: Image
        public var shoppingBagOutlined: Image
        public var starFilled: Image
        public var starOutlined: Image
        public var store: Image
        public var sort: Image
        public var success: Image
        public var warning: Image

        public init(
            add: Image,
            apple: Image,
            arrowDown: Image,
            arrowLeft: Image,
            arrowUp: Image,
            arrowRight: Image,
            camera: Image,
            categories: Image,
            chat: Image,
            check: Image,
            close: Image,
            create: Image,
            delete: Image,
            edit: Image,
            energy: Image,
            explore: Image,
            eyeInvisible: Image,
            eyeVisible: Image,
            facebook: Image,
            filter: Image,
            google: Image,
            hamburgerMenu: Image,
            heartFilled: Image,
            heartOutlined: Image,
            image: Image,
            inbox: Image,
            info: Image,
            linkedIn: Image,
            minus: Image,
            placeholder: Image,
            play: Image,
            profile: Image,
            search: Image,
            send: Image,
            settings: Image,
            shoppingBagFilled: Image,
            shoppingBagOutlined: Image,
            starFilled: Image,
            starOutlined: Image,
            store: Image,
            sort: Image,
            success: Image,
            warning: Image
        ) {
            self.add = add
            self.apple = apple
            self.arrowDown = arrowDown
            self.arrowLeft = arrowLeft
            self.arrowUp = arrowUp
            self.arrowRight = arrowRight
            self.camera = camera
            self.categories = categories
            self.chat = chat
            self.check = check
            self.close = close
            self.create = create
            self.delete = delete
            self.edit = edit
            self.energy = energy
            self.explore = explore
            self.eyeInvisible = eyeInvisible
            self.eyeVisible = eyeVisible
            self.facebook = facebook
            self.filter = filter
            self.google = google
            self.hamburgerMenu = hamburgerMenu
            self.heartFilled = heartFilled
            self.heartOutlined = heartOutlined
            self.image = image
            self.inbox = inbox
            self.info = info
            self.linkedIn = linkedIn
            self.minus = minus
            self.placeholder = placeholder
            self.play = play
            self.profile = profile
            self.search = search
            self.send = send
            self.settings = settings
            self.shoppingBagFilled = shoppingBagFilled
            self.shoppingBagOutlined = shoppingBagOutlined
            self.starFilled = starFilled
            self.starOutlined = starOutlined
            self.store = store
            self.sort = sort
            self.success = success
            self.warning = warning
        }
    }
}

// MARK: - Default theme
public extension Theme {
    static let icons = Icon(
        add: IconTokens.add,
        apple: IconTokens.apple,
        arrowDown: IconTokens.arrowDown,
        arrowLeft: IconTokens.arrowLeft,
        arrowUp: IconTokens.arrowUp,
        arrowRight: IconTokens.arrowRight,
        camera: IconTokens.camera,
        categories: IconTokens.categories,
        chat: IconTokens.chat,
        check: IconTokens.check,
        close: IconTokens.close,
        create: IconTokens.create,
        delete: IconTokens.delete,
        edit: IconTokens.edit,
        energy: IconTokens.energy,
        explore: IconTokens.explore,
        eyeInvisible: IconTokens.eyeInvisible,
        eyeVisible: IconTokens.eyeVisible,
        facebook: IconTokens.facebook,
        filter: IconTokens.filter,
        google: IconTokens.google,
        hamburgerMenu: IconTokens.hamburgerMenu,
        heartFilled: IconTokens.heartFilled,
        heartOutlined: IconTokens.heartOutlined,
        image: IconTokens.image,
        inbox: IconTokens.inbox,
        info: IconTokens.info,
        linkedIn: IconTokens.linkedIn,
        minus: IconTokens.minus,
        placeholder: IconTokens.placeholder,
        play: IconTokens.play,
        profile: IconTokens.profile,
        search: IconTokens.search,
        send: IconTokens.send,
        settings: IconTokens.settings,
        shoppingBagFilled: IconTokens.shoppingBagFilled,
        shoppingBagOutlined: IconTokens.shoppingBagOutlined,
        starFilled: IconTokens.starFilled,
        starOutlined: IconTokens.starOutlined,
        store: IconTokens.store,
        sort: IconTokens.sort,
        success: IconTokens.success,
        warning: IconTokens.warning
    )

    static let `default` = Theme(
        colors: Palette(
                highlight: Palette.Highlight(
                    darkest: ColorTokens.Highlight.darkest,
                    dark: ColorTokens.Highlight.dark,
                    medium: ColorTokens.Highlight.medium,
                    light: ColorTokens.Highlight.light,
                    lightest: ColorTokens.Highlight.lightest
                ),
                neutralLight: Palette.NeutralLight(
                    darkest: ColorTokens.NeutralLight.darkest,
                    dark: ColorTokens.NeutralLight.dark,
                    medium: ColorTokens.NeutralLight.medium,
                    light: ColorTokens.NeutralLight.light,
                    lightest: ColorTokens.NeutralLight.lightest
                ),
                neutralDark: Palette.NeutralDark(
                    darkest: ColorTokens.NeutralDark.darkest,
                    dark: ColorTokens.NeutralDark.dark,
                    medium: ColorTokens.NeutralDark.medium,
                    light: ColorTokens.NeutralDark.light,
                    lightest: ColorTokens.NeutralDark.lightest
                ),
                status: Palette.Support(
                    successDark: ColorTokens.Success.dark,
                    successMedium: ColorTokens.Success.medium,
                    successLight: ColorTokens.Success.light,
                    warningDarkest: ColorTokens.Warning.darkest,
                    warningDark: ColorTokens.Warning.dark,
                    warningMedium: ColorTokens.Warning.medium,
                    errorDarkest: ColorTokens.Error.darkest,
                    errorDark: ColorTokens.Error.dark,
                    errorMedium: ColorTokens.Error.medium
                )
            ),
        typography: Typography(
            h1: FontTokens.Heading.h1,
            h2: FontTokens.Heading.h2,
            h3: FontTokens.Heading.h3,
            h4: FontTokens.Heading.h4,
            h5: FontTokens.Heading.h5,
            bodyL: FontTokens.Body.l,
            bodyM: FontTokens.Body.m,
            bodyS: FontTokens.Body.s,
            caption: FontTokens.Caption.m,
            buttonL: FontTokens.Action.l,
            buttonM: FontTokens.Action.m,
            buttonS: FontTokens.Action.s
        ),
        icons: Theme.icons
    )
}

// MARK: - Environment
private struct ThemeKey: EnvironmentKey {
    static let defaultValue: Theme = .default
}

public extension EnvironmentValues {
    var theme: Theme {
        get { self[ThemeKey.self] }
        set { self[ThemeKey.self] = newValue }
    }
}

public extension View {
    func theme(_ theme: Theme) -> some View {
        environment(\.theme, theme)
    }
}


