From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: backport fix for correctly render cursors
Date: Fri, 23 Dec 2022 10:30:52 +0000
Message-ID: <207113.c1363827829@nixpkgs.nixlore.dev>
In-Reply-To: <207113@nixpkgs.nixlore.dev>
References: <207113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207113#issuecomment-1363827829
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[3.24.36](https://gitlab.gnome.org/GNOME/gtk/-/compare/3.24.35...3.24.36) is tagged, hopefully it can also cover the issue (still [didn't test](https://github.com/NixOS/nixpkgs/pull/207100#issuecomment-1361424648) yet) :bow: (the commit msg should be prefixed with `gtk3: ` so ofborg can build this automatically)
