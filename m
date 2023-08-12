From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Sat, 12 Aug 2023 15:55:27 +0000
Message-ID: <248701.c1675974538@nixpkgs.nixlore.dev>
In-Reply-To: <248701@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#issuecomment-1675974538
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested also the build of the following attributes (ofborg listed and tested them earlier:

```
tests.testers.runNixOSTest-example
tests.nixos-functions.nixos-test
nixos-option
nixos-install-tools
nixos-rebuild
tests.testers.nixosTest-example
tests.trivial-builders.references
home-manager
```
