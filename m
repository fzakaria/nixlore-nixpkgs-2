From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Sun, 22 Jun 2025 21:14:00 +0000
Message-ID: <248000.c2994454516@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2994454516
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still waiting on the above PRs, but we also need https://github.com/NixOS/nixpkgs/pull/419096 to fix the tests.

We're still on 2.4.1 due to an upstream conflict with `protobuf`/`grpcio`, but once that's been cleared and a new release made, we can update to 2.5.1.
