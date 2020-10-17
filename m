From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sat, 17 Oct 2020 23:07:56 +0000
Message-ID: <100861.c711091703@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711091703
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that suggest that other parts of the nixokgs changed? Changes/upgrades in other libraries may cause issue.

It doesn't [appear](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh) that `makeWrapper` has changed at least.
