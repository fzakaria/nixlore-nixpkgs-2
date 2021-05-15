From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merge some of flake-utils into nixpkgs
Date: Sat, 15 May 2021 14:39:04 +0000
Message-ID: <123117.c841668770@nixpkgs.nixlore.dev>
In-Reply-To: <123117@nixpkgs.nixlore.dev>
References: <123117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123117#issuecomment-841668770
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially, this PR could also gain a `lib.systems.eachDefault` for the common case. And if you have a full list of all the tiers, happy to add those as well.
