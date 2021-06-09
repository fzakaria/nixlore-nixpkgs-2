From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: remove
Date: Wed, 09 Jun 2021 13:39:25 +0000
Message-ID: <126192.c857703001@nixpkgs.nixlore.dev>
In-Reply-To: <126192@nixpkgs.nixlore.dev>
References: <126192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126192#issuecomment-857703001
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebasing from master to {staging,staging-next,whatever}. The action you linked will only rebase on the same branch, e.g. master on master.

Isn't that handled by changing the base branch? I wonder if it's really possible to do automatically if two branches diverge.
