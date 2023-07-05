From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Wed, 05 Jul 2023 07:43:11 +0000
Message-ID: <241481.c1621213052@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1621213052
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without the rename works fine, would suggest to limit this pull request to the update and open a second PR focused on tweaking the settings of the nixos module.

I'm OK with this, @Luflosi would that be fine for you too? If so I'll remove the `mkRenamedOptionModule` from this PR and open a new one for the module.
