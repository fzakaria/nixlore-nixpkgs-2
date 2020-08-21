From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 22:02:21 +0000
Message-ID: <95885.c678534916@nixpkgs.nixlore.dev>
In-Reply-To: <95885@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#issuecomment-678534916
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deepin packages look to be failing because of `deepin.dde-api`,  I've marked it as broken:  https://github.com/NixOS/nixpkgs/commit/2da8587c010649ebd65813b64eedca0cbfbf911f
