From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Tue, 14 Jun 2022 20:46:53 +0000
Message-ID: <168413.c1155696413@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1155696413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims that [97c4382](https://github.com/NixOS/nixpkgs/commit/97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be) `fixLibtool(): patch ./configure, add `file` to common-path.nix` broke `abuild` in `staging` and `staging-next`:

I am investigating.

Don't hesitate to revert this if it's blocking other people's progress.

You can expect a more detailed response from me within the next 12 hours (likely much sooner than that).
