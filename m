From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.eth-hash: fix the build by not depending on safe-pysha3
Date: Sun, 21 May 2023 22:11:46 +0000
Message-ID: <233264.c1556306806@nixpkgs.nixlore.dev>
In-Reply-To: <233264@nixpkgs.nixlore.dev>
References: <233264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233264#issuecomment-1556306806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this then trigger a rebuild for grab-site ?

@ofborg build grab-site
