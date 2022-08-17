From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Wed, 17 Aug 2022 00:56:16 +0000
Message-ID: <187009.c1217327667@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1217327667
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this related to this bug or rather a candidate for a separate bug report?

Separate bug.  I saw this occur here: https://github.com/NixOS/nixpkgs/pull/182189#pullrequestreview-1046678010

But I was not able to reproduce it when I dug into it a few days later.  I assumed it was a PBKAC with the way I tested it the first time 😥

Edit: just read the rest of the comments, maybe not a separate bug then?  I'll dig in more later
