From: "hnry" <hnry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium based browsers segfault under video playback
Date: Sat, 05 Aug 2023 18:23:11 +0000
Message-ID: <246605.c1666574116@nixpkgs.nixlore.dev>
In-Reply-To: <246605@nixpkgs.nixlore.dev>
References: <246605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246605#issuecomment-1666574116
X-GitHub-Login: hnry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reinstalled Nix, used same configuration to setup and the issue went away.

Then my best guess is I must've borked my KDE environment, most likely by using plasma/x11 and plasma/wayland. Though I've tried the issue in hyprland?, I'm really not sure. Closing though.
