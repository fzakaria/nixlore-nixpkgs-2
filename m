From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Jetbrains IDEs to latest release (2022.2.3)
Date: Mon, 10 Oct 2022 20:49:15 +0000
Message-ID: <195409.c1273806866@nixpkgs.nixlore.dev>
In-Reply-To: <195409@nixpkgs.nixlore.dev>
References: <195409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195409#issuecomment-1273806866
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building some of the apps on linux-x86_64 and macos-aarch64,

In the meantime, commit message should conform to the convention on CONTRIBUTING.md:

`(pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)`

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

In the past this has been `jetbrains: update` with some more details on subsequent lines of the commit message.
