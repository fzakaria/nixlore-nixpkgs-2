From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trinity Desktop Environment
Date: Tue, 16 Feb 2021 09:41:57 +0000
Message-ID: <108967.c779712736@nixpkgs.nixlore.dev>
In-Reply-To: <108967@nixpkgs.nixlore.dev>
References: <108967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108967#issuecomment-779712736
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about developing inside a separate repo as a **flake**? :snowflake:

This would drastically decrease the cost of integration while remains accessible to users. After most of the things are done, it can be included in [nix-community](https://github.com/nix-community) and make use of the binary-cache there.

You can also ask for help on [NixOS Discourse](https://discourse.nixos.org/) when encountering problems.
