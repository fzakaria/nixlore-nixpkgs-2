From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Mon, 21 Mar 2022 23:17:41 +0000
Message-ID: <164820.c1074515981@nixpkgs.nixlore.dev>
In-Reply-To: <164820@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#issuecomment-1074515981
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nvidia does have a [Download cuDNN v7.6.5 (November 18th, 2019), for CUDA 10.2](https://developer.nvidia.com/rdp/cudnn-archive#a-collapse765-102).

But I'm going to keep pushing on this v8.3 upgrade for now and see if I can figure it out. (Just trying the pytorch 1.10 build against it now myself)
