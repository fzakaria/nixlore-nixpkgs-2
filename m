From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Mon, 18 Jan 2021 22:55:41 +0000
Message-ID: <108562.c762504047@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-762504047
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is activity on the repo you can try to fetch the latest commit. If that is from 2009 or 2010 than I wouldn't feel bad removing it if it is not vital for the ecosystem.

The sourceforge repo for that project doesn't even exist any more, so I think it's safe to assume `secs2d` (along with is sibling packages `secs1d` and `secs3d` are not actively maintained either. 

What would be the best way to remove them from the PR? A revert seems excessive. Rebase and drop the relevant commits?
