From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: 9.1.0 -> 10.2.0
Date: Mon, 27 Jun 2022 18:50:06 +0000
Message-ID: <179254.r1020626055@nixpkgs.nixlore.dev>
In-Reply-To: <179254@nixpkgs.nixlore.dev>
References: <179254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179254#pullrequestreview-1020626055
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've been looking into how to fix building the manpages, but I'm not totally sure how to. We could just disable generation of them when cross-compiling for now.
