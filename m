From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: 3.10 -> 3.11
Date: Fri, 25 Aug 2023 08:46:53 +0000
Message-ID: <249731.c1693004361@nixpkgs.nixlore.dev>
In-Reply-To: <249731@nixpkgs.nixlore.dev>
References: <249731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249731#issuecomment-1693004361
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall we also update `doc/languages-frameworks/python.section.md` and the release note?

I've created a commit proposing those updates in https://github.com/NixOS/nixpkgs/commit/4b0b9d00fd2a1d323a2df7d7c1c8cfc4dfa19993 . I expect there will be some review comments / iteration on getting this 'just right'.

I would propose we merge this PR as-is so we can start ironing out any bugs with python 3.11 ASAP, and iterate on the messaging in parallel.
