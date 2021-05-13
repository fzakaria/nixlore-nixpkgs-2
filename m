From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RX 6700 XT not supported by amdgpu driver
Date: Thu, 13 May 2021 18:34:57 +0000
Message-ID: <122776.c840750936@nixpkgs.nixlore.dev>
In-Reply-To: <122776@nixpkgs.nixlore.dev>
References: <122776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122776#issuecomment-840750936
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have researched this a bit now, and it comes down to the graphics card not yet being supported by the driver. [See this post](https://bbs.archlinux.org/viewtopic.php?id=265263)

I am unsure with what needs to be done to fix this in NixOS
