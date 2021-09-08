From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 16:24:08 +0000
Message-ID: <137070.c915384494@nixpkgs.nixlore.dev>
In-Reply-To: <137070@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#issuecomment-915384494
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The advantage is that if you have multiple IPFS nodes on your network they can discover each other and share data without going over the internet.
