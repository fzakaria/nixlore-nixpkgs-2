From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sun, 17 Mar 2024 22:18:10 +0000
Message-ID: <232458.c2002636221@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2002636221
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mcwitt try this commit: [graham33@1ed0f5c](https://github.com/graham33/nixpkgs/commit/1ed0f5c959947d2d707d991a4804438ef73eb204) - it seemed to fix it for me

@graham33 Can confirm this fixes the issue for me. Thanks! Do you think we should PR this?
