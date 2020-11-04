From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.7.3 -> 3.9.1
Date: Wed, 04 Nov 2020 15:00:02 +0000
Message-ID: <97266.c721782691@nixpkgs.nixlore.dev>
In-Reply-To: <97266@nixpkgs.nixlore.dev>
References: <97266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97266#issuecomment-721782691
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest nix release (13 days ago) does not seem to have the patch I issued.  Nor does it seem to use nlohmann_json at all.  But the patch is still in master.

I assume when nix updates their json support via a cherry-pick it will work.  And ofborg seems green.  So I don't think there's anything blocking.
