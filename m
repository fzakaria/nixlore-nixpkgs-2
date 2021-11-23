From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: 1.5.1 -> 1.5.5
Date: Tue, 23 Nov 2021 22:47:35 +0000
Message-ID: <147004.r814254508@nixpkgs.nixlore.dev>
In-Reply-To: <147004@nixpkgs.nixlore.dev>
References: <147004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147004#pullrequestreview-814254508
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good. I found that it also works with complete removal of pytest-runner from setup_requires like in [cpplint#177](https://github.com/cpplint/cpplint/issues/177).

Reviewed-by: lostnet <lostnet@users.noreply.github.com>
