From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Instructions to add a new module test to nixosTests
Date: Mon, 27 Jun 2022 18:22:16 +0000
Message-ID: <178966.c1167717125@nixpkgs.nixlore.dev>
In-Reply-To: <178966@nixpkgs.nixlore.dev>
References: <178966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178966#issuecomment-1167717125
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for helping improve the docs.

I've been working on some changes to make the test framework nicer, adding some features and improving documentation as well. Ignoring the fact that I've changed `handleTest` to `runTest`, I think I've covered your change [here](https://github.com/NixOS/nixpkgs/pull/176557/files#diff-53201fd9a776413fa35cb167cab111999bafe5580f579c80eaa850678a7b4599) with a section that explains how to wire it up.
