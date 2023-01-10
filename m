From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lens: 5.5.3 -> 6.3.0
Date: Tue, 10 Jan 2023 19:53:58 +0000
Message-ID: <209958.r1242875198@nixpkgs.nixlore.dev>
In-Reply-To: <209958@nixpkgs.nixlore.dev>
References: <209958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209958#pullrequestreview-1242875198
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit nitpicky, but could you reverse the order of the commits (e.g. swap the lines in `git rebase -i HEAD~2`) so that eval doesn't break between them?
