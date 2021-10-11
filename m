From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix spatialite support
Date: Mon, 11 Oct 2021 09:03:54 +0000
Message-ID: <140950.c939832395@nixpkgs.nixlore.dev>
In-Reply-To: <140950@nixpkgs.nixlore.dev>
References: <140950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140950#issuecomment-939832395
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is required to enable spatialite.
gdal 2.4 is currently also build without spatialite support. This can also be fixed the same way.
