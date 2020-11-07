From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Sat, 07 Nov 2020 15:56:41 +0000
Message-ID: <98176.c723462356@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-723462356
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the command as the jellyfin user on the command line succeeds. 

I don't know how to emulate the restricted execution environment of the systemd service when the security options are enabled...
