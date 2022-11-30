From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit marked as insecure causes nixos-unstable to fail evaluation for dbus
Date: Wed, 30 Nov 2022 20:04:25 +0000
Message-ID: <203111.c1332677107@nixpkgs.nixlore.dev>
In-Reply-To: <203111@nixpkgs.nixlore.dev>
References: <203111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203111#issuecomment-1332677107
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely there must be a general way to resolve this back to a setting in `/etc/nixos`? I'm in the process of upgrading from nixpkgs 22.05 to 22.11, and bisecting my entire configuration is going to be extremely painful.
