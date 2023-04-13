From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.4.6 -> 2.5.2
Date: Thu, 13 Apr 2023 03:01:20 +0000
Message-ID: <225411.c1506262429@nixpkgs.nixlore.dev>
In-Reply-To: <225411@nixpkgs.nixlore.dev>
References: <225411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225411#issuecomment-1506262429
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@betaboon 
I apologize for the aggressive tone.
It is important that the package is updated properly, so let's continue with this PR.

Since `pdm` is an application and `installer` is not yet a major release, I think it would be good to keep the explicit version pinning.
However, since the `installer` does not seem to be updated frequently, I feel that pinning is unnecessary now.
