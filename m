From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 23.4.1 -> 23.5.1
Date: Tue, 02 May 2023 11:18:41 +0000
Message-ID: <229451.c1531295174@nixpkgs.nixlore.dev>
In-Reply-To: <229451@nixpkgs.nixlore.dev>
References: <229451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229451#issuecomment-1531295174
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a suggestion: you can use nix-update-script to automate future bumps so bots such as r-ryantm can send future updates.
> 
> Ana example using it is gnome terminal. The file is `pkgs/desktops/gnome/core/gnome-terminal/default.nix`.

 Added a passthru.updateScript
