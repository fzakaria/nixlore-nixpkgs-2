From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not find the Qt platform plugin "xcb" in "" while in wireshark nix-shell (installed version works fine)
Date: Sun, 07 Mar 2021 01:38:45 +0000
Message-ID: <115297.c792149460@nixpkgs.nixlore.dev>
In-Reply-To: <115297@nixpkgs.nixlore.dev>
References: <115297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115297#issuecomment-792149460
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might try running `wrapQtAppsHook` in that shell.
