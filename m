From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sat, 09 Oct 2021 16:12:08 +0000
Message-ID: <140701.c939321180@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-939321180
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I will remove the "convert xyz to fetchYarnDeps" again, and we can do that in seperate PRs. For now I just want to add fetchYarnDeps with this PR.
I think happysalada is right: Update scripts will mostly prevent these kinds of human errors.
