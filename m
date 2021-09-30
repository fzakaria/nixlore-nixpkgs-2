From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: cont. remove <cyclades.h> from libsanitizer
Date: Thu, 30 Sep 2021 05:34:40 +0000
Message-ID: <139812.c930798614@nixpkgs.nixlore.dev>
In-Reply-To: <139812@nixpkgs.nixlore.dev>
References: <139812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139812#issuecomment-930798614
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `hip` package is a significant downstream dependent. I don’t think we have an automated test suite for it, but building it is good.

Thanks. I was able to build the `hip` package without issue.
