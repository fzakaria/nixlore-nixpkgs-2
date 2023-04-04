From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.openmp: apply #197674 (fix cross compile)
Date: Tue, 04 Apr 2023 11:45:49 +0000
Message-ID: <222903.c1495829595@nixpkgs.nixlore.dev>
In-Reply-To: <222903@nixpkgs.nixlore.dev>
References: <222903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222903#issuecomment-1495829595
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what to test here, I will try:

@ofborg build pkgsCross.aarch64-multiplatform.llvmPackages_git.openmp
