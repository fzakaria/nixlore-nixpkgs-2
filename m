From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshping: fix static build
Date: Tue, 22 Mar 2022 15:32:56 +0000
Message-ID: <164605.c1075330911@nixpkgs.nixlore.dev>
In-Reply-To: <164605@nixpkgs.nixlore.dev>
References: <164605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164605#issuecomment-1075330911
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you  `git commit --amend --no-edit` and `git push [your remote] --force-with-lease`, ofborg should be happy again. When GitHub's API was having issues recently, ofborg pushed too many statuses to your commit and can't push anymore. Sorry for the inconvenience.
