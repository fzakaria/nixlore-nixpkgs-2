From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Fri, 16 Sep 2022 10:38:47 +0000
Message-ID: <186940.c1249209051@nixpkgs.nixlore.dev>
In-Reply-To: <186940@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#issuecomment-1249209051
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186940` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  5 packages failed to build:

- python310Packages.dbus-python-client-gen
- python310Packages.into-dbus-python
- python39Packages.dbus-python-client-gen
- python39Packages.into-dbus-python
- stratis-cli

  4 packages built:

- python310Packages.dbus-signature-pyparsing
- python310Packages.hs-dbus-signature
- python39Packages.dbus-signature-pyparsing
- python39Packages.hs-dbus-signature
