From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 18 Oct 2022 13:12:02 +0000
Message-ID: <186316.c1282364676@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1282364676
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: I think some of these commits can be squashed. For example, I don't think we need a large auto-generated dependencies diff and then a switch to fetchYarnDeps (deleting that file) right after. If you disagree, though, happy to discuss.
