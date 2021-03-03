From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: remove win64 workaround to fix aarch64-darwin
Date: Wed, 03 Mar 2021 19:54:33 +0000
Message-ID: <114530.c790013092@nixpkgs.nixlore.dev>
In-Reply-To: <114530@nixpkgs.nixlore.dev>
References: <114530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114530#issuecomment-790013092
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 you quoted the upstream commit right above your question:

* https://github.com/python/cpython/commit/e6b247c8e524dbe5fc03b3492f628d0d5348bc49

It links to the following issue:

* https://bugs.python.org/issue35523

Looks like Fedora carried this very patch since 2012.
