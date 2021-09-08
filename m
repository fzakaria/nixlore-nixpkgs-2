From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 09:30:30 +0000
Message-ID: <137070.c915074096@nixpkgs.nixlore.dev>
In-Reply-To: <137070@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#issuecomment-915074096
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did miss that option. How about setting that default to false ?
I'm going to test it.
Perhaps adding in the description to not enable this if you are using a cloud provider.
