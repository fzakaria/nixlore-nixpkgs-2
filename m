From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 4.0.4 -> 4.0.5
Date: Sun, 01 Nov 2020 04:02:30 +0000
Message-ID: <102309.c720023103@nixpkgs.nixlore.dev>
In-Reply-To: <102309@nixpkgs.nixlore.dev>
References: <102309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102309#issuecomment-720023103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102309` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- haskellPackages.bindings-lxc
- lxd
- rubyPackages.ruby-lxc (rubyPackages_2_6.ruby-lxc)
- rubyPackages_2_5.ruby-lxc
- rubyPackages_2_7.ruby-lxc

  4 packages built:

- anbox
- lxc
- pipework
- python27Packages.lxc

Edit: I think this failed due to network issues.
