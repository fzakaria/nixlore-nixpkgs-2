From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcsvc-proto: fix cross-compilation
Date: Wed, 21 Oct 2020 16:05:43 +0000
Message-ID: <101234.c713684810@nixpkgs.nixlore.dev>
In-Reply-To: <101234@nixpkgs.nixlore.dev>
References: <101234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101234#issuecomment-713684810
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `boot.binfmt.emulatedSystems = [ "armv7l-linux" ];` in my nixos configuration, so I missed this! I'll take a look at this soon.
