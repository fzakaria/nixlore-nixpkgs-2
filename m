From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-panel: 4.16.2 -> 4.16.3
Date: Thu, 06 May 2021 13:39:24 +0000
Message-ID: <121918.c833531108@nixpkgs.nixlore.dev>
In-Reply-To: <121918@nixpkgs.nixlore.dev>
References: <121918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121918#issuecomment-833531108
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121918` at 95b47511 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_dockbarx_plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin
- xmonad_log_applet_xfce

  28 packages built successfully:

- xfce.orage
- xfce.xfce4-battery-plugin (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-datetime-plugin (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dict
- xfce.xfce4-eyes-plugin (xfce.xfce4_eyes_plugin)
- xfce.xfce4-fsguard-plugin (xfce.xfce4_fsguard_plugin)
- xfce.xfce4-genmon-plugin (xfce.xfce4_genmon_plugin)
- xfce.xfce4-i3-workspaces-plugin
- xfce.xfce4-mailwatch-plugin (xfce.xfce4_mailwatch_plugin)
- xfce.xfce4-mpc-plugin (xfce.xfce4_mpc_plugin)
- xfce.xfce4-namebar-plugin (xfce.xfce4_namebar_plugin)
- xfce.xfce4-netload-plugin (xfce.xfce4_netload_plugin)
- xfce.xfce4-notes-plugin (xfce.xfce4_notes_plugin)
- xfce.xfce4notifyd (xfce.xfce4-notifyd)
- xfce.xfce4panel (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)
- xfce.xfce4-pulseaudio-plugin (xfce.xfce4_pulseaudio_plugin)
- xfce.xfce4-screenshooter
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- xfce.xfce4-systemload-plugin (xfce.xfce4_systemload_plugin)
- xfce.xfce4-timer-plugin (xfce.xfce4_timer_plugin)
- xfce.xfce4-verve-plugin (xfce.xfce4_verve_plugin)
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin (xfce.xfce4_xkb_plugin)

--------

Result of `nixpkgs-review pr 121918` at 95b47511 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_dockbarx_plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin
- xmonad_log_applet_xfce

  28 packages built successfully:

- xfce.orage
- xfce.xfce4-battery-plugin (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-datetime-plugin (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dict
- xfce.xfce4-eyes-plugin (xfce.xfce4_eyes_plugin)
- xfce.xfce4-fsguard-plugin (xfce.xfce4_fsguard_plugin)
- xfce.xfce4-genmon-plugin (xfce.xfce4_genmon_plugin)
- xfce.xfce4-i3-workspaces-plugin
- xfce.xfce4-mailwatch-plugin (xfce.xfce4_mailwatch_plugin)
- xfce.xfce4-mpc-plugin (xfce.xfce4_mpc_plugin)
- xfce.xfce4-namebar-plugin (xfce.xfce4_namebar_plugin)
- xfce.xfce4-netload-plugin (xfce.xfce4_netload_plugin)
- xfce.xfce4-notes-plugin (xfce.xfce4_notes_plugin)
- xfce.xfce4notifyd (xfce.xfce4-notifyd)
- xfce.xfce4panel (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)
- xfce.xfce4-pulseaudio-plugin (xfce.xfce4_pulseaudio_plugin)
- xfce.xfce4-screenshooter
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- xfce.xfce4-systemload-plugin (xfce.xfce4_systemload_plugin)
- xfce.xfce4-timer-plugin (xfce.xfce4_timer_plugin)
- xfce.xfce4-verve-plugin (xfce.xfce4_verve_plugin)
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin (xfce.xfce4_xkb_plugin)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/xfce4-panel/default.nix:44:15:
```
   |
44 |   patches = [ ./xfce4-panel-datadir.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
