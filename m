From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 10.1.1 -> 10.1.2
Date: Mon, 31 Jan 2022 22:36:06 +0000
Message-ID: <157465.c1026281338@nixpkgs.nixlore.dev>
In-Reply-To: <157465@nixpkgs.nixlore.dev>
References: <157465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157465#issuecomment-1026281338
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically this is `ghidra-bin` package you're bumping - we now have a source-built `ghidra` too, added in #152021. It would be good if you could reflect that in the commit message. Even better would be to bump both in the same PR.
