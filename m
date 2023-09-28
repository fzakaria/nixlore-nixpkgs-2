From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: Fix udev rules installation
Date: Thu, 28 Sep 2023 02:48:16 +0000
Message-ID: <130551.c1738360683@nixpkgs.nixlore.dev>
In-Reply-To: <130551@nixpkgs.nixlore.dev>
References: <130551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130551#issuecomment-1738360683
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have these commits been implemented?

I installed `pkgs.mixxx` in my configuration.nix file, but I still receive a `Your account needs write access to USB HID controllers.`, which I'm assuming Mixxx and udev rules aren't configured properly(?)
