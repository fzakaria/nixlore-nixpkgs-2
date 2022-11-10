From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: 0.0.6 -> 0.0.7
Date: Thu, 10 Nov 2022 13:38:35 +0000
Message-ID: <200121.r1175798183@nixpkgs.nixlore.dev>
In-Reply-To: <200121@nixpkgs.nixlore.dev>
References: <200121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200121#pullrequestreview-1175798183
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`broken = stdenv.isDarwin;` should not apply any more.
