From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Thu, 21 Apr 2022 16:02:10 +0000
Message-ID: <169428.c1105417091@nixpkgs.nixlore.dev>
In-Reply-To: <169428@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#issuecomment-1105417091
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please try ` depsBuildBuild = [ buildPackages.stdenv.cc ];` Unconditionally

It doesn't work for me.
