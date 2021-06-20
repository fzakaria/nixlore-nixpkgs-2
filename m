From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --use-remote-sudo
Date: Sun, 20 Jun 2021 09:06:04 +0000
Message-ID: <127284.c864522822@nixpkgs.nixlore.dev>
In-Reply-To: <127284@nixpkgs.nixlore.dev>
References: <127284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127284#issuecomment-864522822
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run a couple of installer tests to be sure, but the line only affects `--target-host` without `--no-remote-nix`, anyway.
