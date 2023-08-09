From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Wed, 09 Aug 2023 20:09:24 +0000
Message-ID: <225401.c1672076529@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1672076529
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been suggested more than once to split this huge PR in two. One containing the new builder, and another one containing the updated derivation.

This is now (almost) done:

- Find the PR containing only the new builder at https://github.com/NixOS/nixpkgs/pull/248184
- Find the PR containing the updated derivation at: (it will be available next week)

I will now close this PR and update this post when the second PR will be done.
