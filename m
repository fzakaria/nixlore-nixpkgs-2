From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Batch update aws packages
Date: Tue, 30 Aug 2022 15:04:07 +0000
Message-ID: <180422.c1231795287@nixpkgs.nixlore.dev>
In-Reply-To: <180422@nixpkgs.nixlore.dev>
References: <180422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180422#issuecomment-1231795287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the same problem that we had in https://github.com/NixOS/nixpkgs/pull/169909

I don't really want to pin i686 to an older version if we need to start pin other aws libraries to an older version, too.
