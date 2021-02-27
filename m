From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: fix flaky test on macOS
Date: Sat, 27 Feb 2021 20:03:02 +0000
Message-ID: <114580.c787127650@nixpkgs.nixlore.dev>
In-Reply-To: <114580@nixpkgs.nixlore.dev>
References: <114580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114580#issuecomment-787127650
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both failed packages seem broken in master already:

* https://hydra.nixos.org/job/nixpkgs/trunk/archivy.x86_64-linux
* https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.labelbox.x86_64-linux
