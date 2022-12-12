From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: 2.7.6 -> 2.7.7, 3.0.4 -> 3.0.5, 3.1.2 -> 3.1.3
Date: Mon, 12 Dec 2022 13:32:27 +0000
Message-ID: <202772.c1346507049@nixpkgs.nixlore.dev>
In-Reply-To: <202772@nixpkgs.nixlore.dev>
References: <202772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202772#issuecomment-1346507049
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can remove the problematic patches in patchsets.nix.

>If we want to update 2.7.x and 3.0.x in a separate PR, I'd be happy to provide that.

We need to solve 3.1.x because we use that version to bootstrap the other rubies  https://github.com/NixOS/nixpkgs/pull/192860




---

Closing this PR, because I won't be able to work on this until mid January.  
The democratically elected president of Peru, my country, was overthrown in a coup by the fascist congress https://multipolarista.com/2022/12/10/peru-coup-president-pedro-castillo/
