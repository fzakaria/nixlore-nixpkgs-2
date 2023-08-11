From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Fri, 11 Aug 2023 12:29:32 +0000
Message-ID: <228899.c1674687812@nixpkgs.nixlore.dev>
In-Reply-To: <228899@nixpkgs.nixlore.dev>
References: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899#issuecomment-1674687812
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to scudo from hardened malloc and I'm getting this error too
