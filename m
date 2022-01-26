From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-basic-release-checks: recurse into package sets
Date: Wed, 26 Jan 2022 16:48:53 +0000
Message-ID: <156870.c1022388200@nixpkgs.nixlore.dev>
In-Reply-To: <156870@nixpkgs.nixlore.dev>
References: <156870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156870#issuecomment-1022388200
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the basic checks will now take over an hour (~1h30), as opposed to ~15 minutes currently. Maybe that's not acceptable? I wonder if this should be done in OfBorg instead (cc @grahamc)
