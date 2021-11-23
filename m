From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Tue, 23 Nov 2021 20:46:21 +0000
Message-ID: <144627.c977156139@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-977156139
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The branch off just occurred a few moments ago. This means that any new fixes that land between now and the actual release should follow the usual backport procedure going forward. New fixes should go to `master` and backported to `release-21.11`.

Ouch. I may have backported some PRs to `staging-21.11` instead.

Can we remove the `backport staging-21.11` label? It is confusing.
