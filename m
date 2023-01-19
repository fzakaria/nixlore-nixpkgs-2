From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxload: changed $out/sbin to $out/bin
Date: Thu, 19 Jan 2023 23:42:40 +0000
Message-ID: <211624.c1397749208@nixpkgs.nixlore.dev>
In-Reply-To: <211624@nixpkgs.nixlore.dev>
References: <211624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211624#issuecomment-1397749208
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or just mv sbin to bin? sbin has nearly no practical usages these days. Even on non NixOS distributions.
