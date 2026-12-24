# Problems and fixes

**The screen is blank after Clear data on Google Play services.** On this TV that button opens a page Play services does
not have, so it crashes again and again. Press Home. If that does not help, run
`scripts/tv.sh 'am force-stop com.google.android.gms; input keyevent HOME'`, or unplug the TV for 10 seconds.
The launcher no longer offers it, but TV system settings > Apps still does.

**The TV cannot be reached.** Check that it is on, that USB debugging is on and that its IP address has not changed.
In standby this TV drops off the network, so wake it with the remote.

**The remote's Settings button does nothing inside apps.** It needs the launcher's accessibility helper. A force stop
of the launcher turns the helper off; run `scripts/install.sh` again.

**Holding a volume button moves only one step.** The same helper can cause this. Keep only the sleep timer's:
`scripts/tv.sh 'settings put secure enabled_accessibility_services io.github.luyzfernando08.sleeptimer/.SleepService'`

**An HDMI device is missing from Inputs.** Open **More inputs**. To always list every port, set `inputs_connected_only`
to `false` in the theme's `config.json` and apply it again.

**There is no button to clear all RAM.** This firmware ignores an app that tries to close others. Android also refills
the memory by itself, so a cleaner app would not help.

**The build cannot download Gradle.** If IPv6 is broken on your network, run
`export JAVA_TOOL_OPTIONS=-Djava.net.preferIPv4Stack=true` first.
