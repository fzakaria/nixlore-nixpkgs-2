From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeroad/0ad crashes when starting
Date: Sun, 11 Oct 2020 18:31:07 +0000
Message-ID: <100256.c706747527@nixpkgs.nixlore.dev>
In-Reply-To: <100256@nixpkgs.nixlore.dev>
References: <100256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100256#issuecomment-706747527
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I further tried forking the nixpkgs repo (as described in  https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) and adding the patch mentioned in https://trac.wildfiregames.com/ticket/4360 following the idea that it might be due my cpu (AMD Ryzen 5 3600) ... the error persists even with this patch.
