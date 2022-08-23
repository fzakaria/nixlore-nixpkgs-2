From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sioyek build fails with mupdf 1.20.x
Date: Tue, 23 Aug 2022 14:50:34 +0000
Message-ID: <187823.c1224185528@nixpkgs.nixlore.dev>
In-Reply-To: <187823@nixpkgs.nixlore.dev>
References: <187823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187823#issuecomment-1224185528
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so that's why it didn't work when I just tried with `fetchSubmodules` to see if it would. I'll look closer at Sioyek's build scripts and see if I can get it working, thanks!
