From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 16:10:15 +0000
Message-ID: <172320.c1122600164@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122600164
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks ! Any clue on how to force a new evaluation on hydra?

No, but not sure if this is a good idea. I mean, almost every PR here is important for those that need it, if we had to restart hydra evals on each PR merged we would never get anywhere.
