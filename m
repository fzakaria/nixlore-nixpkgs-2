From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-20.09 got force push?
Date: Mon, 18 Jan 2021 21:16:22 +0000
Message-ID: <109384.c762473750@nixpkgs.nixlore.dev>
In-Reply-To: <109384@nixpkgs.nixlore.dev>
References: <109384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109384#issuecomment-762473750
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra not this PR, but the branch protection might. I think it's fine, but we need to test it. I think the best would be to sync on IRC and try it, see if it breaks anything, and quickly revert otherwise. Worst case, we still have the PR returning a broken status, but not enforced.
