From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixpkgs manual: doc python: reference api coverage
Date: Tue, 22 Aug 2023 15:49:38 +0000
Message-ID: <250780.rc1301853032@nixpkgs.nixlore.dev>
In-Reply-To: <250780.patch.96531ee1d5f4@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev> <250780.patch.96531ee1d5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780#discussion_r1301853032
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md

I'm still thinking whether it's best to provide the API as a flattened list of headers instead of nested headers.

With the current manual rendering, I prefer the flattened approach, hence why this commit implements for the time being.
