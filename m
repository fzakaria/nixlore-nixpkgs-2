From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-cola: cannot invoke rebase editor from within git-cola
Date: Tue, 08 Jun 2021 07:32:28 +0000
Message-ID: <126131.c856530997@nixpkgs.nixlore.dev>
In-Reply-To: <126131@nixpkgs.nixlore.dev>
References: <126131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126131#issuecomment-856530997
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR for this issue in git-cola: https://github.com/git-cola/git-cola/pull/1143
I'm not sure whether this patch is the right way for git-cola to behave, but otherwise I'm afraid a NixOS-specific patch is needed.
