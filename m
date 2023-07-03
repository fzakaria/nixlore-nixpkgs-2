From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: change the description of the display manager service
Date: Mon, 03 Jul 2023 21:42:37 +0000
Message-ID: <241320.c1619180820@nixpkgs.nixlore.dev>
In-Reply-To: <241320@nixpkgs.nixlore.dev>
References: <241320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241320#issuecomment-1619180820
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit about the commit message:

* Commit subject line shouldn't have trailing dot. (And ideally <= 50 chars.)
* It doesn't explain why the current state is confusing and why the change improves the situation -- only the PR message does. Copy that part of the PR message into the commit please?

(I keep wondering why people tend to not explain their work in commit messages, but instead only do it in the PR messages.)
