From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Sat, 29 Aug 2020 17:19:19 +0000
Message-ID: <96432.c683318349@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-683318349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought compression could be enabled/disabled at any time, shouldn't you be able to just say `zfs set compression=zstd-3 tank`?
