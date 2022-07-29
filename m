From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: init at 1.6.0
Date: Fri, 29 Jul 2022 05:50:46 +0000
Message-ID: <183005.r1055041000@nixpkgs.nixlore.dev>
In-Reply-To: <183005@nixpkgs.nixlore.dev>
References: <183005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183005#pullrequestreview-1055041000
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the pinned Boost version may cause ABI issues for downstream projects, but I am not sure how to best prevent that.

Other than that, this look OK to me.
