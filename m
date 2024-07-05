From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Fri, 05 Jul 2024 15:46:15 +0000
Message-ID: <129442.c2211094030@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-2211094030
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you'll also need to enable the `Fcitx 5` virtual keyboard in Plasma settings under Keyboard > Virtual Keyboard (technically you should enable `Fcitx 5 Wayland Launcher` but it seems to revert to `Fcitx 5` afterwards and still work fine:
![image](https://github.com/NixOS/nixpkgs/assets/2588851/926a9700-5464-4fec-b9dc-0eb053924f09)
