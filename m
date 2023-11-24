From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Fri, 24 Nov 2023 20:06:17 +0000
Message-ID: <238711.c1826051559@nixpkgs.nixlore.dev>
In-Reply-To: <238711@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#issuecomment-1826051559
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin should be all good now, thanks to the recently landed stdenv rework, and codesigning the bundle executable so it doesn't segfault.
