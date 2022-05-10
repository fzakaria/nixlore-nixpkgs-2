From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.name-that-hash: init at 1.10
Date: Tue, 10 May 2022 07:30:52 +0000
Message-ID: <172296.r967295094@nixpkgs.nixlore.dev>
In-Reply-To: <172296@nixpkgs.nixlore.dev>
References: <172296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172296#pullrequestreview-967295094
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo contains [tests](https://github.com/HashPals/Name-That-Hash/tree/main/tests). Could you check if they could be executed?

Add `pythonImportsCheck` as additional safeguard.
