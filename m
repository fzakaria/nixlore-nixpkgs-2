From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.10 -> 1.11 , lumpy: 0.3.0 -> 0.3.1
Date: Fri, 30 Oct 2020 08:52:55 +0000
Message-ID: <100814.c719427710@nixpkgs.nixlore.dev>
In-Reply-To: <100814@nixpkgs.nixlore.dev>
References: <100814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100814#issuecomment-719427710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why the linux nixpkgs-review is so flaky. I build all packages manually and they succeeded. Maybe something about machine is not quite right.

Edit:

``platforms = platforms.x86_64;`` shouldn't not mean the package is broken on darwin. I am confused.
