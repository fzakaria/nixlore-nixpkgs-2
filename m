From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 13:56:11 +0000
Message-ID: <207109.c1366670800@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366670800
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my kernel to linuxPackages_6_0.  I was using the default (5.15).

It seems that the stuff is working now, even the container. 

![Screenshot_20221228-105429](https://user-images.githubusercontent.com/15693688/209822752-1c927aea-58f0-406f-99ce-b43c8ffa26b0.png)
