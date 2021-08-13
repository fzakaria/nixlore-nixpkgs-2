From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.mod_perl2 fails to build on master
Date: Fri, 13 Aug 2021 11:50:40 +0000
Message-ID: <133751.c898403006@nixpkgs.nixlore.dev>
In-Reply-To: <133751@nixpkgs.nixlore.dev>
References: <133751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133751#issuecomment-898403006
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for reporting.

This affects perl-5.34 and mod_perl-2.0.11, perl-5.32 is not affected.

Bug and patch discussed here: https://github.com/Perl/perl5/issues/18617

Patch incoming
