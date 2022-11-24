From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etcd: add package option
Date: Thu, 24 Nov 2022 08:50:36 +0000
Message-ID: <202611.c1326132739@nixpkgs.nixlore.dev>
In-Reply-To: <202611@nixpkgs.nixlore.dev>
References: <202611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202611#issuecomment-1326132739
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just because other modules have a package option doesn't mean it needs to be added here.

I don't see any benefit from adding it and it may actually be confusing for users at it implies that other versions could be used.
