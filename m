From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute_mptcp: fix preConfigure
Date: Fri, 11 Sep 2020 09:54:45 +0000
Message-ID: <97747.c690995017@nixpkgs.nixlore.dev>
In-Reply-To: <97747@nixpkgs.nixlore.dev>
References: <97747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97747#issuecomment-690995017
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes the iproute default.nix has a new substitute call in the preConfigure to patch temporarily some version
