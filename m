From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Wed, 28 Sep 2022 10:20:06 +0000
Message-ID: <174802.c1260697456@nixpkgs.nixlore.dev>
In-Reply-To: <174802@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#issuecomment-1260697456
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @minijackson for your work so far on this. As @jcelerier and I discussed in the score Matrix room, this PR builds and runs both as-is and for version 3.1.1. (I think the build fails for 3.1.2 but haven’t investigated.) I finally figured out the problem with the custom UI display of LV2 plugins (please see the review).

I’m with @magnetophon in being interested in an audio production nixpkgs workgroup. Perhaps the [NixOS Audio Matrix room](https://matrix.to/#/#audio:nixos.org) is a good place to discuss.
