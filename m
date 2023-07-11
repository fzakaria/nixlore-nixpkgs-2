From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 06:47:12 +0000
Message-ID: <236274.r1523525421@nixpkgs.nixlore.dev>
In-Reply-To: <236274@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#pullrequestreview-1523525421
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There should only be two commits in this pr, one adding yourself as a maintainer and one adding the package so you should squash those commits into one called: `opensycl: init at 0.9.4`
653cac9ca5cf647e6803d20bbf7b47f1dc0aeae1
795048472823a81d0d60ce26a2573957be20aa04
a1ff16245072d5c5a68ffd65bb1acd5943906b4a
375bf643952dbea22f831c81008c7adc542347b2

you can pass `--amend` to the `git commit` command, this will automatically add your new changes to your last commit.
