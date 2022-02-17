From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Thu, 17 Feb 2022 12:36:23 +0000
Message-ID: <160102.c1042905833@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1042905833
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Segfault occurs after reporting that the tests run successfully on `x86_64-darwin` and `aarch64-darwin` Nix-CI.

Not sure if the problem is in the upstream or here.

Otherwise, all the builds are successful.

https://logs.nix.ci/?key=nixos/nixpkgs.160102&attempt_id=10b5c39c-4bef-4edd-ac75-d5a495e214b6
