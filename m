From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl: 5.34.1 -> 5.36.0, perldevel: 5.35.9 -> 5.37.0, perl-cross: 31dac3e2 -> c8760457
Date: Wed, 03 Aug 2022 12:26:21 +0000
Message-ID: <176320.c1203882306@nixpkgs.nixlore.dev>
In-Reply-To: <176320@nixpkgs.nixlore.dev>
References: <176320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176320#issuecomment-1203882306
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `perl536` builds fine on my M1 +1

Thx for testing. On a sidenote, going to perl536 I'm hoping to be able to shim dependencies for Module::Build and friends for perl-cross builds with the new builtins::
