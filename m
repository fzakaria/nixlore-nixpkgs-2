From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] refmt: init at 1.16.0
Date: Mon, 12 Jun 2023 12:53:33 +0000
Message-ID: <236054.r1474860494@nixpkgs.nixlore.dev>
In-Reply-To: <236054@nixpkgs.nixlore.dev>
References: <236054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236054#pullrequestreview-1474860494
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh wait.
Can you please split the change to `maintainers/maintainer-list.nix` into its own separate commit called `maintainers: add deemp`?

So two commits total:
1. `maintainers: add deemp`
1. `refmt: init at 1.16.0`

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers
