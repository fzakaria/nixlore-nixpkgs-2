From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: expose optional scp support
Date: Fri, 12 Nov 2021 17:45:02 +0000
Message-ID: <136006.c967299422@nixpkgs.nixlore.dev>
In-Reply-To: <136006@nixpkgs.nixlore.dev>
References: <136006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136006#issuecomment-967299422
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the default priority of the package should be changed such that the `scp` utility from `openssh` is prefered over `dropbear`'s `scp`.
