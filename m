From: "awb99" <awb99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum wayland foreign distro broken
Date: Thu, 09 Mar 2023 15:38:40 +0000
Message-ID: <220260.c1462269664@nixpkgs.nixlore.dev>
In-Reply-To: <220260@nixpkgs.nixlore.dev>
References: <220260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220260#issuecomment-1462269664
X-GitHub-Login: awb99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

codium --version
1.75.0
d48b950f7741008f7fb375881b45188dd73ecac4
x64

nix-env --version
nix-env (Nix) 2.5.1

There is no /run/dbus folder. I believe guix starts dbus with GNOME desktop.
