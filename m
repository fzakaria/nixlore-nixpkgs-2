From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: use fetchYarnDeps
Date: Wed, 06 Sep 2023 13:53:05 +0000
Message-ID: <253576.c1708420665@nixpkgs.nixlore.dev>
In-Reply-To: <253576@nixpkgs.nixlore.dev>
References: <253576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253576#issuecomment-1708420665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question though: should this be treewide, changing all `yarnEnv` invocations?

Yes, whereever possible.
