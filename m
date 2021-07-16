From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-feedback: 1.0 -> 6.0.0
Date: Fri, 16 Jul 2021 03:58:49 +0000
Message-ID: <130333.c881158128@nixpkgs.nixlore.dev>
In-Reply-To: <130333@nixpkgs.nixlore.dev>
References: <130333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130333#issuecomment-881158128
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130333` at f11b21f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- pantheon.elementary-feedback
- pantheon.elementary-greeter
- pantheon.switchboard-plug-about
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/elementary-feedback/default.nix:72:5:
```
   |
72 |     maintainers = pantheon.maintainers;
   |     ^
```
--------

Result of `nixpkgs-review pr 130333` at f11b21f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- pantheon.elementary-feedback
- pantheon.elementary-greeter
- pantheon.switchboard-plug-about
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
