From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: foldingathome
Date: Wed, 02 Aug 2023 16:11:59 +0000
Message-ID: <246631.c1662504663@nixpkgs.nixlore.dev>
In-Reply-To: <246631@nixpkgs.nixlore.dev>
References: <246631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246631#issuecomment-1662504663
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is related to https://github.com/NixOS/nixpkgs/pull/245894. Henceforth, all python2 builds will be broken. I am trying to pin nixpkgs before this commit, and I will report back how it goes.
