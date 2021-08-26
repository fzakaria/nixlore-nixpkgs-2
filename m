From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: patch dependency to avoid panics
Date: Thu, 26 Aug 2021 17:10:26 +0000
Message-ID: <135804.c906590442@nixpkgs.nixlore.dev>
In-Reply-To: <135804@nixpkgs.nixlore.dev>
References: <135804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135804#issuecomment-906590442
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 the goal of opening the PR was to host the patch; the version in nixpkgs is v0.20.0 but their master branch has evolved since 0.20.0, and the patch needed for nixpkgs doesn't apply on their master branch, so I'd need to open another PR anyway (or rebase the existing PR branch now that the original patch is hosted somewhere)
