From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Thu, 30 Jun 2022 12:12:46 +0000
Message-ID: <178290.c1171143228@nixpkgs.nixlore.dev>
In-Reply-To: <178290@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#issuecomment-1171143228
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps @fpletz could review the changes, as it touches the `networking.nix` test?

We can also run all tests on hydra after the current https://hydra.nixos.org/jobset/nixos/python-test-refactoring completes.
