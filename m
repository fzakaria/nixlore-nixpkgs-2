From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: fix test expecting mbedtls 2.28.0
Date: Sat, 03 Dec 2022 13:48:10 +0000
Message-ID: <204283.c1336164336@nixpkgs.nixlore.dev>
In-Reply-To: <204283@nixpkgs.nixlore.dev>
References: <204283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204283#issuecomment-1336164336
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our current practice is to disable these version tests, a better way would be disabling them automatically when system deps are in use, I would file a upstream issue later, for now this is fine.

Updated the PR to disable the test. Thanks.
