# Mi TV cleanup

A faster, cleaner home screen for a Xiaomi Mi TV, with fewer preinstalled apps, a RAM and storage view, a sleep timer
and 32 wallpapers. No root, and the setup scripts uninstall nothing.

![Home screen](docs/images/home.jpg)

Built on [CleanYourTV](https://github.com/Gathin23/cleanyourtv) by Gathin. This repo holds my debloat lists, theme
and scripts, plus a patch with the features I added to its launcher.

**Tested on one TV only:** Xiaomi MiTV-AXFR1, Android TV 11 (build RTT0.210630.002.485), 1 GB RAM, 720p.
On another model, check every package in `lists/` before you turn it off.

## What it adds

| | |
|---|---|
| ![RAM menu](docs/images/ram.jpg) | ![Storage](docs/images/storage.jpg) |
| **RAM button:** memory in use, and by which apps. Select an app to open its page and stop it. | **Storage:** what fills the TV, largest first. Clear an app's cache or data, or uninstall it. |
| ![Uninstall apps](docs/images/uninstall.jpg) | ![Wallpapers](docs/images/wallpapers.jpg) |
| **Uninstall apps:** only the apps you can remove. The TV asks first. | **Wallpapers with previews:** 32 pictures in different styles. |
| ![Gear menu](docs/images/menu.jpg) | ![Sleep timer](docs/images/sleep-timer.jpg) |
| **Gear menu:** the settings you use, in one place. | **Sleep timer:** 15 to 120 minutes, with a warning in the last minute. |
| ![Clock screensaver](docs/images/clock.jpg) | ![Play services warning](docs/images/play-services.jpg) |
| **Clock screensaver** over your wallpaper. | **A guard for Play services:** clearing its data blanked the screen on this TV. |

It also sets animations to half length, colours the Wi-Fi icon by connection state, and lists only connected inputs.

The sleep timer, clock screensaver, Wi-Fi colours, inputs filter and base theme come from CleanYourTV. The patch adds the
RAM, Storage and Uninstall pages, the wallpaper previews and the Play services guard, and restyles the settings and
timer pages to match.

## Quick start

You need a Mac or Linux computer on the same network as the TV, Git, Python 3, JDK 17 or later and Android SDK 34.

1. On the TV, open Settings > Device Preferences > About and press OK on **Build** seven times. Then turn on
   **USB debugging** in Developer options.
2. Find the TV's IP address in its network settings, then run:

```bash
scripts/setup.sh                             # downloads CleanYourTV and adds the patch
export TV_HOST=192.168.1.50                  # your TV's address
scripts/tv.sh --probe                        # accept the question on the TV
scripts/backup.sh                            # save the current state first
scripts/debloat.sh lists/1-telemetry.txt     # then check that the TV still works
scripts/debloat.sh lists/2-patchwall.txt
scripts/debloat.sh lists/3-preloads.txt      # edit first: remove what you use
scripts/debloat.sh lists/4-setup-wizard.txt
scripts/install.sh                           # launcher, sleep timer, theme
```

3. Press Home and check that the new home screen opens. Only then turn off the old one:

```bash
scripts/tv.sh 'pm disable-user --user 0 com.google.android.tvlauncher'
```

4. **Turn USB debugging off on the TV when you finish.** While it is on, other devices on your network can try to
   connect. Restart the TV, then check: `cleanyourtv/tools/venv/bin/python cleanyourtv/tools/adb-closed.py $TV_HOST`

## Undo

`TV_HOST=<tv ip> scripts/restore.sh` turns the apps and the old home screen back on and resets the settings. It needs
the records in `~/.cleanyourtv/`, so run it from the same computer and folder. I have not run it from start to finish.

## More

- [How to do things](docs/how-to.md): wallpapers, dock, sleep timer, RAM, ad blocking, one app back
- [Problems and fixes](docs/troubleshooting.md)
- [What each list turns off](lists/)

## Credits and licence

MIT, see [LICENSE](LICENSE). CleanYourTV is copyright Gathin. The Sleep Timer add-on is by luyzfernando08. The Outfit
font is under the [SIL Open Font License](FONT-LICENSE-OFL.txt). Wallpapers are not stored here as files: setup copies
them from CleanYourTV, whose `themes/*/CREDITS.md` names the sources it lists. App names and logos in the screenshots
belong to their owners. This project is not affiliated with Xiaomi or Google.
