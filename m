From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] milkytracker: adopt, 1.03.00 -> 1.04.00
Date: Thu, 06 Jul 2023 21:14:17 +0000
Message-ID: <241669.c1624318044@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669#issuecomment-1624318044
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg says
```
Compiling /tmp/nix-build-milkytracker-1.04.00.drv-0/source/src/tracker/cocoa/resources/Application.xib
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
make[2]: *** [src/tracker/CMakeFiles/tracker.dir/build.make:1517: src/tracker/MilkyTracker.app/Contents/MacOS/MilkyTracker] Error 1
```
So back to Linux-only we go. :cry:
