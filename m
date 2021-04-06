From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Tue, 06 Apr 2021 14:55:24 +0000
Message-ID: <116074.r629073969@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#pullrequestreview-629073969
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No objections here.

I'm not 100% sure hydra will enjoy this pretty crazy (but apparently necessary) buildPhase. If it doesn't, there's no dependency on this package elsewhere, it won't be a big deal. We'll move on from there.

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
