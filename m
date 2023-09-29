From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Fri, 29 Sep 2023 13:37:12 +0000
Message-ID: <257452.c1740911650@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1740911650
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ak-coram Your comment was super helpful, thanks! I think we're just dealing with sbcl support here, not ecl. There's a frozen set of quicklisp packages that get periodically updated, unsure who on the nixpkgs side would make that happen.
