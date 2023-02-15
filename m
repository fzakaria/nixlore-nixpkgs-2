From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: 3.2.2 -> 3.2.2.1
Date: Wed, 15 Feb 2023 23:19:45 +0000
Message-ID: <216182.c1432215295@nixpkgs.nixlore.dev>
In-Reply-To: <216182@nixpkgs.nixlore.dev>
References: <216182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216182#issuecomment-1432215295
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke `pkgsMusl.wxGTK32`

Please, when changing source reference, certify that patches still apply.

Also there was a note to test for it at patches:
> On upgrade, please test building wxwidgets for pkgsMusl, and remove this patch if unnecessary.
