From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] json-c: 0.13.1 -> 0.14
Date: Fri, 19 Jun 2020 13:29:38 +0000
Message-ID: <90883.c646636405@nixpkgs.nixlore.dev>
In-Reply-To: <90883@nixpkgs.nixlore.dev>
References: <90883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90883#issuecomment-646636405
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks for the clue. Looks like it's a bug in the upstream CMakefile.txt, opened a PR: zmap/zmap#609.
