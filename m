From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_4_hardened: don't build on x86_64-linux anymore
Date: Fri, 19 Aug 2022 19:06:33 +0000
Message-ID: <187409.c1221012316@nixpkgs.nixlore.dev>
In-Reply-To: <187409@nixpkgs.nixlore.dev>
References: <187409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187409#issuecomment-1221012316
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought so originally but then I found that older branches build and even 5.4 builds on aarch64-linux, so _theoretically_ those might be used by someone.
