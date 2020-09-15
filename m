From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Tue, 15 Sep 2020 09:45:10 +0000
Message-ID: <92708.c692603095@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-692603095
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there is a newer version of freeimage (r1859 / 3.19.0) which fedora uses [since 2 months ago](https://src.fedoraproject.org/rpms/freeimage/c/b66646279733c55a7e5c5b9c652549c8e650559b?branch=master). It makes a lot of the patches redundant, which is nice.
