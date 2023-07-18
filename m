From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] setuptools-scm: add setup hook for version and sources inclusion
Date: Tue, 18 Jul 2023 16:59:26 +0000
Message-ID: <229460.c1640607986@nixpkgs.nixlore.dev>
In-Reply-To: <229460@nixpkgs.nixlore.dev>
References: <229460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229460#issuecomment-1640607986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also not compatible with https://github.com/NixOS/nixpkgs/commit/5b90f7a6a942ec630ea24cc202bb2a57b3f726a4

I removed the commit from the current python-unstable run again until we find a solution to these problems.

It would also be really cool if you could include a treewide commit cleaning up SETUPTOOLS_SCM_PRETEND_VERSION.
