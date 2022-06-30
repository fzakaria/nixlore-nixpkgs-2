From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to build Parcel on macOS (nodePackages.parcel)
Date: Thu, 30 Jun 2022 10:23:30 +0000
Message-ID: <179640.c1171041057@nixpkgs.nixlore.dev>
In-Reply-To: <179640@nixpkgs.nixlore.dev>
References: <179640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179640#issuecomment-1171041057
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this issue caused by `node-gyp-build-optional-packages` is missed in `nodePackages`.
