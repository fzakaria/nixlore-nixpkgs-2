From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/system/boot): make stage-2 respect `boot.initrd.verbose` flag
Date: Fri, 28 Jan 2022 13:06:50 +0000
Message-ID: <155622.c1024198268@nixpkgs.nixlore.dev>
In-Reply-To: <155622@nixpkgs.nixlore.dev>
References: <155622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1024198268
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go for a new flag because it seems weird to be able to enable non-initrd logging using an initrd option
