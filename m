From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Sun, 31 Jul 2022 22:02:27 +0000
Message-ID: <144134.c1200508920@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-1200508920
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac this is actually a big change, so I advertised it at 
https://discourse.nixos.org/t/neovim-changes-in-nixpkgs-aka-stopped-loading-plugins-from-your-home/20684

the manpage says --clean will stop loading shada which is a big change, and a drawback, could you look into how to reenable that please ?
