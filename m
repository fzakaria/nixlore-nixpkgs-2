From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: 5.0.1 -> 5.1.0
Date: Thu, 01 Apr 2021 17:17:43 +0000
Message-ID: <118258.r626486469@nixpkgs.nixlore.dev>
In-Reply-To: <118258@nixpkgs.nixlore.dev>
References: <118258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118258#pullrequestreview-626486469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Something to think about the future:

sogo: Ask if output path include (1.2M) could be split with outputs = [ ... "dev" ];
sogo: Ask if output path lib (86.2M) could be split with outputs = [ ... "lib" ];

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
