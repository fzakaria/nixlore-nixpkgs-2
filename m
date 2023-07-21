From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: fix aarch64 hash
Date: Fri, 21 Jul 2023 19:23:02 +0000
Message-ID: <244697.r1541725875@nixpkgs.nixlore.dev>
In-Reply-To: <244697@nixpkgs.nixlore.dev>
References: <244697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244697#pullrequestreview-1541725875
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The attribute path is `_1password` even though the pname is 1password-cli. Would you mind updating the PR title and commit message?

I built this with the change locally on aarch64-linux and it works.

Reviewed-by: tjni <tjni@users.noreply.github.com>
