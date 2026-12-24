# How to do things

Commands run from the repo folder, with USB debugging on and `export TV_HOST=<tv ip>` set.

## On the TV

| To | Do this |
|---|---|
| Change the wallpaper | Gear > Launcher settings > Wallpaper. **Theme default** changes the picture every 5 minutes. |
| Change how many apps fit in a row | Gear > Launcher settings > Apps per row |
| Set the sleep timer | Gear > Sleep timer. **Schedule** sets weekly times. |
| See what uses memory | Select **RAM**. Select an app, then Force stop. |
| Free storage | Gear > Storage. Clearing the cache is safe. Clearing data signs you out of that app. |
| Remove an app | Gear > Uninstall apps |
| Open an HDMI port that is not listed | Inputs > More inputs |

![Launcher settings](images/launcher-settings.jpg)

The Wi-Fi icon is green online, orange without internet and red offline.

## Turn one app back on

    scripts/tv.sh 'pm enable com.google.android.youtube.tvmusic'

Turn it off again with `pm disable-user --user 0 <package>`.

## Change the dock or add your own wallpapers

Edit `cleanyourtv/work/themes/mitv/`:

- `config.json`: `dock_apps` is the order of the apps in the dock
- `wallpapers/`: JPG, PNG or WebP under 10 MB, 1920x1080 is enough. Use letters, digits, `.`, `_` and `-` in names.
- `wallpapers/captions.txt`: one `file<TAB>name` line for each picture

Then apply it, with no rebuild:

    cleanyourtv/tools/theme.sh cleanyourtv/work/themes/mitv

## Block ads with DNS

    scripts/tv.sh 'settings put global private_dns_mode hostname; settings put global private_dns_specifier dns.adguard-dns.com'

This does not block YouTube ads. If an app stops working, undo it:

    scripts/tv.sh 'settings put global private_dns_mode opportunistic'

## Change the animation speed

`0.5` is half length and `1.0` is normal:

    scripts/tv.sh 'for k in window_animation_scale transition_animation_scale animator_duration_scale; do settings put global $k 1.0; done'
