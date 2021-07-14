From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Wed, 14 Jul 2021 00:50:32 +0000
Message-ID: <124315.c879498718@nixpkgs.nixlore.dev>
In-Reply-To: <124315@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#issuecomment-879498718
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's summarize the discussion so far because the next time I'll have forgotten most of it:

- We should take a look a the `pname`s and compare with Repology
- The `extensionPortalSlug` can be normalized some more.
- Evaluate if some manual renames are worse than the extension portal slugs and drop them (adding legacy alias).
- (list will be expanded)
