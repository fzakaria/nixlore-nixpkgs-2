From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.netcdf: 1.0.17 -> 1.0.18
Date: Wed, 25 Sep 2024 15:06:38 +0000
Message-ID: <260574.c2374364545@nixpkgs.nixlore.dev>
In-Reply-To: <260574@nixpkgs.nixlore.dev>
References: <260574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260574#issuecomment-2374364545
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build because `libnetcdf` is needed at runtime now.
