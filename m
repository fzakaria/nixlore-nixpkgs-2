From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Mon, 27 Sep 2021 11:54:59 +0000
Message-ID: <139159.c927799806@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-927799806
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will help since there are issues with nixpkgs but I am running out of FOSS credits xD
I will try to complete https://github.com/NixOS/nixpkgs/pull/139616 first that should fix the getLuaPath, and will look afterwards into the wrapLua* problem, but I think I know why it fails.
