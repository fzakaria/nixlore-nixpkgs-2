From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix shell completion
Date: Tue, 27 Apr 2021 20:32:44 +0000
Message-ID: <120901.c827910470@nixpkgs.nixlore.dev>
In-Reply-To: <120901@nixpkgs.nixlore.dev>
References: <120901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120901#issuecomment-827910470
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package built successfully:
> 1 suggestion:
> * warning: [stale-substitute](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md)
>   Stale substituteInPlace detected.
>   substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'

This seems like it is out of scope to do as part of this PR.
