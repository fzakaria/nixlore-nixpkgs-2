From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kexec-tools: 2.0.20 -> 2.0.22
Date: Wed, 27 Oct 2021 19:32:38 +0000
Message-ID: <141025.c953246280@nixpkgs.nixlore.dev>
In-Reply-To: <141025@nixpkgs.nixlore.dev>
References: <141025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141025#issuecomment-953246280
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, when rebasing it's best to rebase onto `git merge-base upstream/master upstream/staging` to avoid picking up the extra commits.
