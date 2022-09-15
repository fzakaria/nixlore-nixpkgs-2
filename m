From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.8.9 -> 1.8.10
Date: Thu, 15 Sep 2022 09:20:09 +0000
Message-ID: <191289.c1247826767@nixpkgs.nixlore.dev>
In-Reply-To: <191289@nixpkgs.nixlore.dev>
References: <191289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191289#issuecomment-1247826767
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, `enableParallelBuilding = true;` can be removed since it's default for meson build.
