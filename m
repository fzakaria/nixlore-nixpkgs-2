From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.name-that-hash: init at 1.10
Date: Tue, 10 May 2022 08:20:04 +0000
Message-ID: <172296.c1122079552@nixpkgs.nixlore.dev>
In-Reply-To: <172296@nixpkgs.nixlore.dev>
References: <172296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172296#issuecomment-1122079552
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream repo contains [tests](https://github.com/HashPals/Name-That-Hash/tree/main/tests). Could you check if they could be executed?
> 
> Add `pythonImportsCheck` as additional safeguard.

I have added it to check imports, should be OK now.
I am unsure if it runs the tests, however I couldn't find much on it.

I have fixed all the other comments now :)
