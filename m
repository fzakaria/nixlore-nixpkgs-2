From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Mon, 14 Dec 2020 11:30:11 +0000
Message-ID: <104253.c744378482@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#issuecomment-744378482
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the faulty commit should be reverted, rather this PR should be renamed to better represent that a dependency is added. The commit message should acknowledge the faulty commit and point out the mistake that was left there - and that now it is fixed.
