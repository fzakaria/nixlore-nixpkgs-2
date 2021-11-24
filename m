From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Wed, 24 Nov 2021 04:50:27 +0000
Message-ID: <147075.c977531008@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-977531008
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I tried to build it after adding breakpointHook ( `nix-build ~/src/nixpkgs -A steam` ) , and I get the following error:
https://pastebin.com/2REGNgcn
