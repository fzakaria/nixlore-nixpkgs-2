From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: ensure pre/post phase hooks are strings
Date: Tue, 24 Aug 2021 03:20:00 +0000
Message-ID: <134578.c904291104@nixpkgs.nixlore.dev>
In-Reply-To: <134578@nixpkgs.nixlore.dev>
References: <134578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134578#issuecomment-904291104
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, in the future you can rebase onto `git merge-base master staging` and force push before switching the base branch, to avoid any extra commits showing up

No, my problem was how to change the base branch here in the UI from `staging` to `master`, since I couldn't find it.

The title of the PR needs to be edited and then the option to the base branch is available, which is not very intuitive.
