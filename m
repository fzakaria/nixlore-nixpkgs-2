From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision-bin: 0.11.1 -> 0.12.0
Date: Wed, 23 Mar 2022 04:26:19 +0000
Message-ID: <165284.c1075901901@nixpkgs.nixlore.dev>
In-Reply-To: <165284@nixpkgs.nixlore.dev>
References: <165284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165284#issuecomment-1075901901
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a dependency of #164712
> 
> Does pytorch-bin depend on torchvision-bin? If so that's a problem since torchvision-bin does seem to depend on pytorch-bin.

Sorry confusing wording. #164712 ostensibly depends on #165284 since torchvision-bin depends on pytorch-bin.

Anyway I'll close this PR for now since it's just adding to confusion!
