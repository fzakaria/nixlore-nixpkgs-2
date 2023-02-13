From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 17:28:25 +0000
Message-ID: <216145.c1428359763@nixpkgs.nixlore.dev>
In-Reply-To: <216145@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#issuecomment-1428359763
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal for an update script based on @milahu's. The one change is we skip archive.org. This is not so nice for software archeologists. On the other hand, it results in faster downloads for contemporary users and fewer moving parts here. :+1:/:-1:?
