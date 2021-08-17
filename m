From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.17.1 -> 1.17.2
Date: Tue, 17 Aug 2021 22:11:42 +0000
Message-ID: <133375.c900665514@nixpkgs.nixlore.dev>
In-Reply-To: <133375@nixpkgs.nixlore.dev>
References: <133375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133375#issuecomment-900665514
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra isn't even building the staging branch until it hits staging-next, so not sure why it would stall at this time.

The build works if I prefetch the tarball, not sure what's wrong here.
