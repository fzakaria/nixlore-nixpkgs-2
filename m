From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kcmp() system call
Date: Tue, 16 Feb 2021 09:06:48 +0000
Message-ID: <113236.c779692000@nixpkgs.nixlore.dev>
In-Reply-To: <113236@nixpkgs.nixlore.dev>
References: <113236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113236#issuecomment-779692000
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I said it wrong. I meant `features.criu_revert_expert`. It did act on older kernels before this PR and that property is gone by this commit without explanation.

This should work exactly as before unless I set the parentheses wrong.
