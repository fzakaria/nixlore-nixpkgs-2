From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gnomeExtensions:_41_=E2=86=92_42_updates?=
Date: Fri, 25 Mar 2022 07:03:52 +0000
Message-ID: <165469.c1078718878@nixpkgs.nixlore.dev>
In-Reply-To: <165469@nixpkgs.nixlore.dev>
References: <165469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165469#issuecomment-1078718878
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could `freon` not be packaged with [extensionOverrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/extensions/extensionOverrides.nix) since you only need to apply a patch?

Unsure, afaik it has some nix specific overrides for the extension to work but I have neven tried to move it back to the extensions.json mechanism.
