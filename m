From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sun, 20 Jun 2021 14:15:44 +0000
Message-ID: <127489.c864561674@nixpkgs.nixlore.dev>
In-Reply-To: <127489@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#issuecomment-864561674
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, we should backport the fixes to the files. I don't know the effects of the missing line in `language.def`, but given the "MUST" in the comment, it's probably not good that it's missing in 21.05.

Not a problem. I would keep it on only master first to see if there any any regressions.
