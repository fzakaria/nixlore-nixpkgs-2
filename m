From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix for python 3.11
Date: Thu, 13 Jul 2023 15:56:53 +0000
Message-ID: <242877.c1634499624@nixpkgs.nixlore.dev>
In-Reply-To: <242877@nixpkgs.nixlore.dev>
References: <242877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242877#issuecomment-1634499624
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, it LGTM! Given the number of rebuilds this causes, can we [retarget this onto staging](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)? (From personal experience, this can be a tricky step to get right, so recommend drafting the PR first before attempting this.)
