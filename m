From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix some deps
Date: Sat, 29 Apr 2023 22:57:00 +0000
Message-ID: <226451.r1407033221@nixpkgs.nixlore.dev>
In-Reply-To: <226451@nixpkgs.nixlore.dev>
References: <226451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226451#pullrequestreview-1407033221
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not exactly sure what the effect of the udev change is supposed to be since SteamVR works for me (on Hyprland/Wayland) with and without it. The addition of `xdg-user-dirs` definitely calms down the logs for me though.

Reviewed-by: CobaltCause <CobaltCause@users.noreply.github.com>
