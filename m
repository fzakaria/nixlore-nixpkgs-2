From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Thu, 08 Apr 2021 15:51:00 +0000
Message-ID: <116544.r631565298@nixpkgs.nixlore.dev>
In-Reply-To: <116544@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#pullrequestreview-631565298
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot, very well done!
I've briefly tested `sway`, `dwl`, and `labwc` on my old desktop PC. `nixpkgs-review` result:
```
1 package added:
wayfireApplications-unwrapped.wlroots (init at 0.12.0)

11 packages updated:
dwl fuzzel sway-contrib.grimshot (1.5.1 → 1.6) labwc (2021-02-06 → 2021-03-15) qt-video-wlr sway (1.5.1 → 1.6) sway-contrib.inactive-windows-transparency (1.5.1 → 1.6) sway-unwrapped (1.5.1 → 1.6) waybar wbg-unstable wlroots (0.12.0 → 0.13.0)

12 packages built:
dwl fuzzel labwc qt-video-wlr sway sway-contrib.grimshot sway-contrib.inactive-windows-transparency sway-unwrapped waybar wayfireApplications-unwrapped.wlroots wbg wlroots
```

Reviewed-by: primeos <primeos@users.noreply.github.com>
