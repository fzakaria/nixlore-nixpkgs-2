From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.14.1 -> 0.15.0
Date: Wed, 22 Dec 2021 21:36:42 +0000
Message-ID: <151234.c999895180@nixpkgs.nixlore.dev>
In-Reply-To: <151234@nixpkgs.nixlore.dev>
References: <151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151234#issuecomment-999895180
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done:
```
1 package added:
wayfireApplications-unwrapped.wlroots (init at 0.14.1)

5 packages updated:
fnott qt-video-wlr tinywl (0.14.1 → 0.15.0) waybar wlroots (0.14.1 → 0.15.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-42cb675c148ecc19c7d44d04b1483f3c6fa999da/build.nix
6 packages built:
fnott qt-video-wlr tinywl waybar wayfireApplications-unwrapped.wlroots wlroots
```
