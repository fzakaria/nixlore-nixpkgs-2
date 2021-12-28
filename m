From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 28 Dec 2021 12:22:21 +0000
Message-ID: <142860.c1002070440@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#issuecomment-1002070440
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe @Ericson2314 meant something like `foo*` to match 0 or more files starting with `foo`, and `foo+` to match 1 or more files starting with `foo`?
