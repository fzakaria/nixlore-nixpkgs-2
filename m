From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 28 Jul 2022 07:30:42 +0000
Message-ID: <183099.c1197772003@nixpkgs.nixlore.dev>
In-Reply-To: <183099@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#issuecomment-1197772003
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review! I implemented your suggestions (except for the one from the depending PR). It should now also work on Darwin, though I have no system to test this with. I left the comments to the patches there in addition to the patch names, because I think they add valuable information, though I’m open to removing them.
