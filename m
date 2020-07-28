From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: hidden services can bring-their-own-key
Date: Tue, 28 Jul 2020 23:24:56 +0000
Message-ID: <93804.c665344408@nixpkgs.nixlore.dev>
In-Reply-To: <93804@nixpkgs.nixlore.dev>
References: <93804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93804#issuecomment-665344408
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be better to write a script that uses the Tor socket api to create the service using the key data directly?
