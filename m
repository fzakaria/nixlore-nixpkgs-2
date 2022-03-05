From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Sat, 05 Mar 2022 00:18:13 +0000
Message-ID: <161522.c1059619808@nixpkgs.nixlore.dev>
In-Reply-To: <161522@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#issuecomment-1059619808
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the refactored branch. I also updated my `ffxiv` derivation (see opening comments) to demonstrate how one would override `dxvkPatches` to use the dxvk async patches.
