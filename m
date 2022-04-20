From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] submitting-changes.chapter.md: explain that purple arrows are manual
Date: Wed, 20 Apr 2022 10:09:15 +0000
Message-ID: <162960.c1103753552@nixpkgs.nixlore.dev>
In-Reply-To: <162960@nixpkgs.nixlore.dev>
References: <162960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162960#issuecomment-1103753552
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For practical searching it might be better to suggest something like https://github.com/NixOS/nixpkgs/pulls

Is there something that forces people with the "commit bit" to do these merges by opening a PR and then merging that PR instead of simply pushing a merge commit with `git merge ...; git push`?  The latter wouldn't cause a github pull-request to exist, so it wouldn't show up in a search for pull requests.
