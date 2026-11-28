{ lib, mkTarget, config, ... }:
let
  theme = "stylix";
  shouldEnable = (config.programs.noctalia ? enable && config.programs.noctalia.enable);
in
mkTarget {
  config = [
    ({ colors }: {
      programs.noctalia = lib.optionalAttrs shouldEnable {
        settings.theme = {
          source = "custom";
          custom_palette = theme;
        };

        customPalettes.${theme}.dark = with colors.withHashtag; {
          mPrimary = base0D;
          mOnPrimary = base00;
          mSecondary = base0E;
          mOnSecondary = base00;
          mTertiary = base0C;
          mOnTertiary = base00;
          mError = base08;
          mOnError = base00;
          mSurface = base00;
          mOnSurface = base05;
          mHover = base0C;
          mOnHover = base00;
          mSurfaceVariant = base01;
          mOnSurfaceVariant = base04;
          mOutline = base03;
          mShadow = base00;

          terminal = {
            foreground = base05;
            background = base00;
            cursor = base05;
            cursorText = base00;
            selectionFg = base05;
            selectionBg = base02;
            normal = {
              black = base00;
              red = base08;
              green = base0B;
              yellow = base0A;
              blue = base0D;
              magenta = base0E;
              cyan = base0C;
              white = base05;
            };
            bright = {
              black = base03;
              red = base08;
              green = base0B;
              yellow = base0A;
              blue = base0D;
              magenta = base0E;
              cyan = base0C;
              white = base07;
            };
          };
        };
      };
    })
    ({ polarity }: {
      programs.noctalia = lib.optionalAttrs shouldEnable {
        settings.theme.mode =
          if polarity == "dark" then polarity else "light";
      };
    })
    ({ opacity }: {
      programs.noctalia = lib.optionalAttrs shouldEnable {
        settings = {
          dock.background_opacity = opacity.desktop;
          notification.background_opacity = opacity.popups;
          osd.background_opacity = opacity.popups;
        };
      };
    })
    ({ fonts }: {
      programs.noctalia = lib.optionalAttrs shouldEnable {
        settings.shell.font_family = fonts.sansSerif.name;
      };
    })
    ({ image }: {
      programs.noctalia = lib.optionalAttrs shouldEnable {
        settings.wallpaper.default.path = image;
      };
    })
  ];
}
