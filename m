From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix build on darwin
Date: Tue, 09 Nov 2021 15:51:20 +0000
Message-ID: <145193.c964280863@nixpkgs.nixlore.dev>
In-Reply-To: <145193@nixpkgs.nixlore.dev>
References: <145193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145193#issuecomment-964280863
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll wait until you can confirm if you don't mind. We can just do a revert commit + real fix in a follow up PR after we work something out. (I do have an aarch64-darwin mac next to me but haven't taken plunge on installing nix yet I'm afraid, so can't test myself.)
