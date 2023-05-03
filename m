From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert #224474, git completion command patching
Date: Wed, 03 May 2023 06:14:06 +0000
Message-ID: <229540.c1532496107@nixpkgs.nixlore.dev>
In-Reply-To: <229540@nixpkgs.nixlore.dev>
References: <229540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229540#issuecomment-1532496107
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we revert both commits (as I think we need to) instead of just the one, Hydra might have most of the builds cached from before?
