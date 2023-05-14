From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: init erofs
Date: Sun, 14 May 2023 15:17:19 +0000
Message-ID: <231283.c1546922931@nixpkgs.nixlore.dev>
In-Reply-To: <231283@nixpkgs.nixlore.dev>
References: <231283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231283#issuecomment-1546922931
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231283` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- tests.testers.runNixOSTest-example

  2 packages built:

- tests.testers.nixosTest-example
- tests.trivial-builders.references
