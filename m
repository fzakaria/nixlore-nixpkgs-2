From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.61.0 -> 1.62.0
Date: Fri, 01 Jul 2022 15:32:19 +0000
Message-ID: <179782.c1172467704@nixpkgs.nixlore.dev>
In-Reply-To: <179782@nixpkgs.nixlore.dev>
References: <179782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179782#issuecomment-1172467704
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build on Darwin because cmake is broken.  Apparent fix in https://github.com/NixOS/nixpkgs/pull/167671.
