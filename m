From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain packages do not respect the `NIXOS_OZONE_WL` environment variable
Date: Sat, 27 Jan 2024 23:30:36 +0000
Message-ID: <256401.c1913366625@nixpkgs.nixlore.dev>
In-Reply-To: <256401@nixpkgs.nixlore.dev>
References: <256401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256401#issuecomment-1913366625
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the following is not working: https://github.com/NixOS/nixpkgs/compare/master...abmantis:nixpkgs:patch-2
But this is: https://github.com/NixOS/nixpkgs/compare/master...abmantis:nixpkgs:ferdium_wayland

I do have both NIXOS_OZONE_WL and WAYLAND_DISPLAY set.
