From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 10:10:11 +0000
Message-ID: <122286.c835773222@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-835773222
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. So we see ~5200 that I will mark broken again.

I am confused about llvm. Apparently that package exists as a haskellPackage but is broken as such? Anyways the not working build will be disabled again and llvmPackages.llvm will be alright. So I think there is nothing to do there.
