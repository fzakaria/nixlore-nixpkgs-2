From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.49.0 -> 3.50.2
Date: Tue, 03 Jan 2023 23:59:37 +0000
Message-ID: <208883.c1370342561@nixpkgs.nixlore.dev>
In-Reply-To: <208883@nixpkgs.nixlore.dev>
References: <208883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208883#issuecomment-1370342561
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.pulumi

:point_up: fails for me on x86_64 linux.

Please do a `nixpkgs-review` to check _all_ packages that are affected somehow by pulumi.
