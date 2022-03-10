From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Thu, 10 Mar 2022 00:41:57 +0000
Message-ID: <163075.c1063526469@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#issuecomment-1063526469
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wireplumber is enabled by default [whenever pipewire is](https://github.com/NixOS/nixpkgs/blob/e67dd381d33681ce876030db03bc1e58b6ad075d/nixos/modules/services/desktops/pipewire/wireplumber.nix#L13) since #159546.
