From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.knob: add patch for GHC 9 support
Date: Wed, 16 Mar 2022 01:25:01 +0000
Message-ID: <164339.c1068630383@nixpkgs.nixlore.dev>
In-Reply-To: <164339@nixpkgs.nixlore.dev>
References: <164339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164339#issuecomment-1068630383
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building `husk-scheme` (which makes use of `knob`) and running its tests (no new failures)
