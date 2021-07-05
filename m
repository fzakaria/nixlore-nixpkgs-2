From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: test athUserRegulatoryDomain builds with default kernel
Date: Mon, 05 Jul 2021 12:49:16 +0000
Message-ID: <129321.c874086801@nixpkgs.nixlore.dev>
In-Reply-To: <129321@nixpkgs.nixlore.dev>
References: <129321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129321#issuecomment-874086801
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should make kernel-latest-ath-user-regd an alias of kernel-ath-user-regd as some are used to run this test? We should at least point them to the right one, I guess.

What's the usecase for folks running these tests themselves by name? Is this compatibility concern worth the alias?
