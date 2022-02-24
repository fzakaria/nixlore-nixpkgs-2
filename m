From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: create a step-ca user
Date: Thu, 24 Feb 2022 00:55:50 +0000
Message-ID: <150886.c1049376074@nixpkgs.nixlore.dev>
In-Reply-To: <150886@nixpkgs.nixlore.dev>
References: <150886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150886#issuecomment-1049376074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed this PR. The upstream unit sets the user and group to `step` already... If there isn't any reason to diverge from upstream should we quickly change our user to `step` as well? Doesn't really matter... just thought I'd mention, though. :man_shrugging:
