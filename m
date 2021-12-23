From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add --with-versioned-syms to ncurses' configure.
Date: Thu, 23 Dec 2021 18:07:50 +0000
Message-ID: <138555.r839545565@nixpkgs.nixlore.dev>
In-Reply-To: <138555@nixpkgs.nixlore.dev>
References: <138555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138555#pullrequestreview-839545565
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested building `st` and `zsh` and used diffoscope to confirm that the symbols are versioned now

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
