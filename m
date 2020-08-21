From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 18:27:23 +0000
Message-ID: <95885.c678428203@nixpkgs.nixlore.dev>
In-Reply-To: <95885@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#issuecomment-678428203
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not raised yet but I think it's safe to target master even though there are almost 900 packages to be built. Go packages are fairly fast to build and I was able to build them all over lunch on a single machine.
