From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 19 Jul 2023 06:35:54 +0000
Message-ID: <240329.r1536341054@nixpkgs.nixlore.dev>
In-Reply-To: <240329@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#pullrequestreview-1536341054
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

you should prepend the `anchor-kr` and `anitopy` commit with `python3Packages.`
you should also add `pythonImportsCheck` to every module.
