From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sun, 14 Nov 2021 08:21:35 +0000
Message-ID: <145795.c968245725@nixpkgs.nixlore.dev>
In-Reply-To: <145795@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#issuecomment-968245725
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000 Might be easier to split up this PR into three.
> 
> `etcd` and `etcd_3_4` version bumps could be merged immediately.
> 
> `etcd_3_5` looks like it's needs some changes to the build process.
> 
> `nixos/etcd` + tests + changing default version looks much more complicated with breaking changes that will need to be handled.

No problem, I will do it as soon as I have time. I will close this one for now and leave a comment with the new PRs.

Thanks.
