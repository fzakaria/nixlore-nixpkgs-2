From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.robotframework: 4.1 -> 4.1.1
Date: Thu, 09 Sep 2021 13:02:16 +0000
Message-ID: <137178.c916070752@nixpkgs.nixlore.dev>
In-Reply-To: <137178@nixpkgs.nixlore.dev>
References: <137178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137178#issuecomment-916070752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137178` at f6eb933d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.robotframework-selenium2library <https://gist.github.com/01561fa6909be173dbe4bdf281d9a797>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/82a49a6cc4efdd81c93619a52a7b2116>
- python38Packages.robotframework-tools <https://gist.github.com/ee21fe244e637030e592386e97cc514c>
- python39Packages.robotframework-selenium2library <https://gist.github.com/bdeb574eb3decf58f08fffdcd0141cc3>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/659cd5e582ff06a000c081bb7e19240a>
- python39Packages.robotframework-tools <https://gist.github.com/066c1ae6fe3015ac4916f64317e0fc09>

  14 packages built successfully:

- python38Packages.robomachine
- python38Packages.robotframework
- python38Packages.robotframework-databaselibrary
- python38Packages.robotframework-requests
- python38Packages.robotframework-sshlibrary
- python38Packages.robotstatuschecker
- python38Packages.robotsuite
- python39Packages.robomachine
- python39Packages.robotframework
- python39Packages.robotframework-databaselibrary
- python39Packages.robotframework-requests
- python39Packages.robotframework-sshlibrary
- python39Packages.robotstatuschecker
- python39Packages.robotsuite

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137178` at f6eb933d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.robotframework-selenium2library <https://gist.github.com/72cd34e865b0bfd9431160d6e999ba32>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/7c59d11632628ca40a886fffe49b44f7>
- python38Packages.robotframework-tools <https://gist.github.com/46b2007469c990d7b9823759bdcd5555>
- python39Packages.robotframework-selenium2library <https://gist.github.com/4584d41f2423e6e0a7bb5e63de1a74a5>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/d8a1a65f4ad504f8e8f0d623aa17f864>
- python39Packages.robotframework-tools <https://gist.github.com/cdbc5f33aaf7e4bc821add8adb76cbc5>

  14 packages built successfully:

- python38Packages.robomachine
- python38Packages.robotframework
- python38Packages.robotframework-databaselibrary
- python38Packages.robotframework-requests
- python38Packages.robotframework-sshlibrary
- python38Packages.robotstatuschecker
- python38Packages.robotsuite
- python39Packages.robomachine
- python39Packages.robotframework
- python39Packages.robotframework-databaselibrary
- python39Packages.robotframework-requests
- python39Packages.robotframework-sshlibrary
- python39Packages.robotstatuschecker
- python39Packages.robotsuite

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
