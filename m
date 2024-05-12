From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kbd: add simple tests for binaries
Date: Sun, 12 May 2024 20:20:02 +0000
Message-ID: <256739.c2106364023@nixpkgs.nixlore.dev>
In-Reply-To: <256739@nixpkgs.nixlore.dev>
References: <256739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256739#issuecomment-2106364023
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As first step we can check `--version` on all in `/bin`. Not sure how basic functionality should be tested. There are already NixOS tests.

[testers.testVersion](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion) can help with that.
