From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dante: disable getaddrinfo() checks if cross
Date: Thu, 06 Apr 2023 02:35:18 +0000
Message-ID: <224929.c1498408707@nixpkgs.nixlore.dev>
In-Reply-To: <224929@nixpkgs.nixlore.dev>
References: <224929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224929#issuecomment-1498408707
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.mips64el-linux-gnuabi64.dante
@ofborg build pkgsCross.aarch64-multiplatform.dante
