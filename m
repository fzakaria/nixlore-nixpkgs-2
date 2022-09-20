From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Tue, 20 Sep 2022 08:09:45 +0000
Message-ID: <191926.c1251994378@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1251994378
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually need Julia on `aarch-64`urgently. Can I use the derivation from this PR? If it's working, I might use this branch of Nixpkgs and rebuild my system from it.

Both this derivation and the one from https://github.com/NixOS/nixpkgs/pull/191800 should work, if you are in an urgent need, the binary distribution would save you some non trivial time of compilation.
