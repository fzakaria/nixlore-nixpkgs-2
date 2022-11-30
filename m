From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix link to firefox policy list
Date: Wed, 30 Nov 2022 10:08:25 +0000
Message-ID: <203527.c1331914427@nixpkgs.nixlore.dev>
In-Reply-To: <203527@nixpkgs.nixlore.dev>
References: <203527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203527#issuecomment-1331914427
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we need to makes changes to `master` first and later backport them to 22.11.

To change merge base, please mark the PR as draft and [follow this guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) when changing the merge base to avoid pinging CODEOWNERS. Or you can just open a new PR.
