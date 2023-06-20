From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1.cudatoolkit: Fix build failure over missing QT dependencies
Date: Tue, 20 Jun 2023 18:57:37 +0000
Message-ID: <238341.c1599346980@nixpkgs.nixlore.dev>
In-Reply-To: <238341@nixpkgs.nixlore.dev>
References: <238341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238341#issuecomment-1599346980
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message better begin with the attribute name, e.g. `cudaPackages_12.cudatoolkit: add missing dependencies for nsight-compute` (apparently, some automation relies on that, namely ofborg)
