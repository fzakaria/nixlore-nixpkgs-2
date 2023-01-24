From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Tue, 24 Jan 2023 05:50:03 +0000
Message-ID: <211172.c1401427093@nixpkgs.nixlore.dev>
In-Reply-To: <211172@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#issuecomment-1401427093
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This PR shouldn't revert commits which are not really related to it.

> > It doesn't. OfBorg [shows zero rebuilds](https://github.com/NixOS/nixpkgs/pull/211172#event-8328283408)

> I was looking at the commit history which shows some reverts and back and forth https://github.com/NixOS/nixpkgs/pull/211172/commits

None of them remain reverted by the end of the PR.

Check the [net effect](https://github.com/NixOS/nixpkgs/pull/211172/files) of the entire patch series.
