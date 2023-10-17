From: "chyunsu3" <chyunsu3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Tue, 17 Oct 2023 23:08:11 +0000
Message-ID: <257752.c1767331484@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1767331484
X-GitHub-Login: chyunsu3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nviets Can you try https://github.com/dmlc/xgboost/pull/9684 ? I was able to build it on M1 Mac.
