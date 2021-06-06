From: "gcv" <gcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 `nixos-install` process does not work with `environment.systemPackages`
Date: Sun, 06 Jun 2021 23:49:44 +0000
Message-ID: <125860.c855483808@nixpkgs.nixlore.dev>
In-Reply-To: <125860@nixpkgs.nixlore.dev>
References: <125860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125860#issuecomment-855483808
X-GitHub-Login: gcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home-manager breaks when installed in any way _other_ than with its own dedicated channel. I just ran into this problem: https://github.com/nix-community/home-manager/issues/1267

Could it be related?
