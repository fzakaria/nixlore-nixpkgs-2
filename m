From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: Fix statedirectory issue after upgrade
Date: Thu, 28 Jul 2022 19:38:34 +0000
Message-ID: <182744.c1198555657@nixpkgs.nixlore.dev>
In-Reply-To: <182744@nixpkgs.nixlore.dev>
References: <182744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182744#issuecomment-1198555657
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an issue upstream: https://github.com/owncast/owncast/issues/2023. If my suspicion is correct we don't need the `static` symlink.
