From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox: No module named 'gi'
Date: Sat, 05 Oct 2024 14:02:33 +0000
Message-ID: <235345.c2395068973@nixpkgs.nixlore.dev>
In-Reply-To: <235345@nixpkgs.nixlore.dev>
References: <235345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235345#issuecomment-2395068973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ModuleNotFoundError: No module named 'gi'

This line https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/dropbox/cli.nix#L47 is missing at runtime
