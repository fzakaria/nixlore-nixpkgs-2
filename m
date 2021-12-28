From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: fix map view
Date: Tue, 28 Dec 2021 14:51:32 +0000
Message-ID: <152395.c1002141764@nixpkgs.nixlore.dev>
In-Reply-To: <152395@nixpkgs.nixlore.dev>
References: <152395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152395#issuecomment-1002141764
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to remove/undo all the automatically requested reviewers due to the PR base change?

It will always be nice to mark the PR as draft before changing the merge base. GitHub will not request reviews from CODEOWNERS when the PR is marked as draft. `https://github.com/NixOS/nixpkgs/pull/150968` is a good example for this.
