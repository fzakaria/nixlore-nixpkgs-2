From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Fri, 23 Jan 2026 00:10:19 +0000
Message-ID: <94937.c3787496363@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-3787496363
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is that option not being considered?

If you had applied that suggestion after it was suggested, maybe the reviewers here would have approved the PR.

> It creates no disadvantage for either NixOS proper or other distros using nixpkgs, and fixes the default-path situations for those of us who need to build a POSIX-compliant system.
> 
> Please reopen.

I'm not sure I understand that part, but I won't mind reopen. Please note that you should target branch `staging`, and read [this](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to do that.
