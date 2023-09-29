From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman throws OpenSSL error
Date: Fri, 29 Sep 2023 14:54:57 +0000
Message-ID: <258007.c1741023755@nixpkgs.nixlore.dev>
In-Reply-To: <258007@nixpkgs.nixlore.dev>
References: <258007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258007#issuecomment-1741023755
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooohhhh, no. Somehow I figured that OpenSSL was only used for that initial cert generation and not for runtime TLS. Let me test a couple of fixes. I should be able to get something up today.

Sorry @GetPsyched et al.!
