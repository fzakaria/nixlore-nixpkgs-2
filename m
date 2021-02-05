From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidepid: remove module, it's broken
Date: Fri, 05 Feb 2021 16:06:44 +0000
Message-ID: <111635.c774126186@nixpkgs.nixlore.dev>
In-Reply-To: <111635@nixpkgs.nixlore.dev>
References: <111635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111635#issuecomment-774126186
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it cannot be fixed/is broken for all kernels, I propose removing the module & adding an entry to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/rename.nix
