From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list mesonFlags
Date: Wed, 06 Jul 2022 06:58:03 +0000
Message-ID: <180302.c1175852397@nixpkgs.nixlore.dev>
In-Reply-To: <180302@nixpkgs.nixlore.dev>
References: <180302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180302#issuecomment-1175852397
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is a string-typed mesonFlags in speech-denoiser causing the ofborg eval error
