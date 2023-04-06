From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.8.14 -> 1.10.3
Date: Thu, 06 Apr 2023 02:48:33 +0000
Message-ID: <223229.c1498415698@nixpkgs.nixlore.dev>
In-Reply-To: <223229@nixpkgs.nixlore.dev>
References: <223229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223229#issuecomment-1498415698
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mu4e doesn't play nice with `evil-collection` which breaks things for me with this change (PR here: https://github.com/emacs-evil/evil-collection/pull/720)

I'm very much in favour of waiting until that's fixed.
