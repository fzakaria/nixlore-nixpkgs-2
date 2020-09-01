From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 01 Sep 2020 05:16:09 +0000
Message-ID: <91295.c684281270@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-684281270
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, definitely appreciate the intention. (Un)fortunately Shellcheck is a bunch of Haskell, which leads to dependencies of dependencies that increases the build complexity on aarch64...

BTW, can you update the checkboxes in the PR description? Might have a better chance of merge with that.
