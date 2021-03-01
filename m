From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.5 -> 1.20.4
Date: Mon, 01 Mar 2021 09:40:04 +0000
Message-ID: <114722.c787809277@nixpkgs.nixlore.dev>
In-Reply-To: <114722@nixpkgs.nixlore.dev>
References: <114722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114722#issuecomment-787809277
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blaggacao Could you please tell us a bit more about this PR? What did you test, and does the patch change require release notes for 21.05, or is it just drop-in identical? I noticed you've incorporated some discussion on the old PR regarding nixpkgs vs. NixOS compatibility, which makes me unsure of the status of the NixOS module in this PR. Don't get me wrong, I'm not against that discussion on Discourse, but I want to make sure that this isn't a ninja "policy change" that breaks a bunch of prod clusters. :)
