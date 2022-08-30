From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Batch update aws packages
Date: Tue, 30 Aug 2022 15:33:15 +0000
Message-ID: <180422.c1231831744@nixpkgs.nixlore.dev>
In-Reply-To: <180422@nixpkgs.nixlore.dev>
References: <180422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180422#issuecomment-1231831744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``pkgsi686Linux.nix`` build on first try, ``pkgsi686Linux.aws-sdk-cpp`` is not building and I marked it broken when building with ec2. Not ideal but better than pinning one package right now and more in the future. #188983
