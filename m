From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 19:11:50 +0000
Message-ID: <219235.c1453996918@nixpkgs.nixlore.dev>
In-Reply-To: <219235@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#issuecomment-1453996918
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can add `"\t" = 9;` and `"\n" = 10;` to the ASCII table.

Also added `\r`. What about `\0`, `\a`, etc.?
