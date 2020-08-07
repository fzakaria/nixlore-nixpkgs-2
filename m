From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Fri, 07 Aug 2020 17:55:38 +0000
Message-ID: <94783.c670637060@nixpkgs.nixlore.dev>
In-Reply-To: <94783@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#issuecomment-670637060
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer and @FRidh I'd say I'm complete with this PR and I've added the requested changes. Adding the nixos tests might be extremely tricky due to having to store a cookie and following redirects. The example I posted above should launch a multiuser jupyterhub cluster with 7 kernels.
