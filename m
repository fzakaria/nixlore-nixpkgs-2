From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 02 Nov 2022 23:21:24 +0000
Message-ID: <176950.c1301484210@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#issuecomment-1301484210
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Hmm. I just discovered #43583 and wonder if it still makes sense to continue with this PR.~

It makes sense to me to continue with this PR, since it is already implemented and it may still be useful in situations where fetchGit is not suitable.
