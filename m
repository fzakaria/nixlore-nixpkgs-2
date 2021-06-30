From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf4: build fails on aarch64-darwin
Date: Wed, 30 Jun 2021 09:02:12 +0000
Message-ID: <128717.c871224411@nixpkgs.nixlore.dev>
In-Reply-To: <128717@nixpkgs.nixlore.dev>
References: <128717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128717#issuecomment-871224411
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I looked there too, and there was an issue on the upstream repo in which someone apparently *did* get things building on M1 without patches: https://github.com/Unidata/netcdf4-python/issues/1091
