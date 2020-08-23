From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfkill: remove
Date: Sun, 23 Aug 2020 19:42:44 +0000
Message-ID: <96103.c678815919@nixpkgs.nixlore.dev>
In-Reply-To: <96103@nixpkgs.nixlore.dev>
References: <96103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96103#issuecomment-678815919
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failed because we require that any in-tree packages can't reference the aliases, they must refer to the actual package (`utillinux`).
