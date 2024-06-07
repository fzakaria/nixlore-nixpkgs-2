From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Fri, 07 Jun 2024 07:24:10 +0000
Message-ID: <226339.c2154249596@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-2154249596
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 you had done some work on this. It seems that https://github.com/NixOS/patchelf/pull/544 might be the solution.
It's open for a while, has seen some review and improvements. Is there any way to push this forward?
