From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Fri, 11 Jun 2021 09:11:22 +0000
Message-ID: <120602.c859413856@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-859413856
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i did a try with the links and it does not work.
what we need to make it work is to replace libglvnd's libGL.so.1 by the one from NVidiaLegacy340.
not sure how to do that but i'll give it more thoughts
