From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: support reporters, migrate away from status
Date: Thu, 18 Jun 2020 19:12:04 +0000
Message-ID: <91043.c646254328@nixpkgs.nixlore.dev>
In-Reply-To: <91043@nixpkgs.nixlore.dev>
References: <91043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91043#issuecomment-646254328
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's another failure, which should be covered by the boto* bumps in staging-next.

This PR was based on a previous version of master, and running the tests by checking out this specific commit does work.
