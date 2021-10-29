From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucg: rewrite tests
Date: Fri, 29 Oct 2021 18:33:13 +0000
Message-ID: <143708.c954962934@nixpkgs.nixlore.dev>
In-Reply-To: <143708@nixpkgs.nixlore.dev>
References: <143708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143708#issuecomment-954962934
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not build on ARM because of lack of `cpuid.h`.
