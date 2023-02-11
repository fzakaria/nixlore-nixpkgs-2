From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add artemis
Date: Sat, 11 Feb 2023 10:13:54 +0000
Message-ID: <215735.r1294491127@nixpkgs.nixlore.dev>
In-Reply-To: <215735@nixpkgs.nixlore.dev>
References: <215735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215735#pullrequestreview-1294491127
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You typically add yourself as a maintainer in the same PR as creating a new package or updating a package. Adding yourself to the ``maintainer-list`` without adding yourself in the ``meta.maintainers`` field of a package/module has no effect AFAIK.
