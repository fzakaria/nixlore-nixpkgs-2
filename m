From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: always use shared library from dotnet-sdk
Date: Wed, 24 May 2023 12:00:12 +0000
Message-ID: <233675.c1560988753@nixpkgs.nixlore.dev>
In-Reply-To: <233675@nixpkgs.nixlore.dev>
References: <233675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233675#issuecomment-1560988753
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate? `nixpkgs` does not in any way support window builds, so it would be useless to add a case for it.

I just thought there might be something like `CMAKE_SHARED_LIBRARY_PREFIX` in nixpkgs, but I had a look and there's not.  Sorry for the noise.
