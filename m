From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add variant to not set ForwardX11
Date: Tue, 19 Dec 2023 18:26:58 +0000
Message-ID: <253147.c1863279309@nixpkgs.nixlore.dev>
In-Reply-To: <253147@nixpkgs.nixlore.dev>
References: <253147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253147#issuecomment-1863279309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not share this issue. `~/.ssh/config` is loaded before `/etc/ssh/ssh_config` according to `ssh -vvvvvvv`

My config is to complex 🤦🏼
I have an include somewhere in my user config which loads the system wide config.
