From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apology
Date: Thu, 01 Jun 2023 16:35:50 +0000
Message-ID: <235420.c1572378297@nixpkgs.nixlore.dev>
In-Reply-To: <235420@nixpkgs.nixlore.dev>
References: <235420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235420#issuecomment-1572378297
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing to worry about. This happens on a regular basis on nixpkgs and we tend to lock these PRs, because alot of committers get subscribed to these PRs and while we can remove their review requests, we cannot unsubscribe them.

Most of the time PRs are created against the wrong branch. Authors then should set the PR to draft status before attempting a rebase.

This is ultimately an oversight in GitHub's CODEOWNERS feature.
