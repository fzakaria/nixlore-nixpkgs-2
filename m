From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center dies on clicking "View and Customize Shortcuts"
Date: Sat, 27 Aug 2022 08:01:55 +0000
Message-ID: <188404.c1229146850@nixpkgs.nixlore.dev>
In-Reply-To: <188404@nixpkgs.nixlore.dev>
References: <188404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188404#issuecomment-1229146850
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, on the phone and missed that. Also forgot to mention you need to re-log in since the module sets new environment variables.

Actually, I've set `programs.gpaste.enable = true` [when I installed NixOS](https://github.com/SamLukeYes/nixos/blob/5f9781231e74497ac34e430cdd4022082be26e14/programs.nix#L10) and reboot my system every day, but still found the issue yesterday :confused:
