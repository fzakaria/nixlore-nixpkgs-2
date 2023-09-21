From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 17:09:08 +0000
Message-ID: <256472.c1729979741@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729979741
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As maintainer of `sudo` I'm perfectly fine with (1) as a solution to the shared maintainership problem (and only to that problem - please don't interpret that as an LGTM from me of the approach of that PR as a whole, this is not a review of the design or the implementation of that integration of `sudo-rs` in NixOS).

From my reading of @RaitoBezarius's initial comment I suspect this is not the only issue that he feels needs to be resolved though.
