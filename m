From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alacritty: init
Date: Tue, 04 Oct 2022 17:01:33 +0000
Message-ID: <194233.c1267298231@nixpkgs.nixlore.dev>
In-Reply-To: <194233@nixpkgs.nixlore.dev>
References: <194233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194233#issuecomment-1267298231
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that this is very simple and wouldn't really hurt to configure without a module. But I don't see why this would be a problem, considering there are already so many modules that are even simpler than this:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bcc.nix
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash-my-aws.nix
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/file-roller.nix
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/haguichi.nix
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/xfconf.nix
and more
