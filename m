From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Call for help: build failure: tensorflow
Date: Tue, 19 Sep 2023 01:10:14 +0000
Message-ID: <250245.c1724685539@nixpkgs.nixlore.dev>
In-Reply-To: <250245@nixpkgs.nixlore.dev>
References: <250245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250245#issuecomment-1724685539
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress and re-added `abseil` and `protobuf`. Since I'm on the way to achieving parity with the previous build with respect to system library integration, I'll start to roll this into a PR: https://github.com/NixOS/nixpkgs/pull/255998
