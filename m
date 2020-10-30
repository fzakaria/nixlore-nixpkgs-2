From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.10 -> 1.11 , lumpy: 0.3.0 -> 0.3.1
Date: Fri, 30 Oct 2020 08:38:53 +0000
Message-ID: <100814.c719421812@nixpkgs.nixlore.dev>
In-Reply-To: <100814@nixpkgs.nixlore.dev>
References: <100814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100814#issuecomment-719421812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unode those packages have a ``meta.broken = true`` for darwin so they are not build. I can try to build them if you want but I would move this to a separate PR.
