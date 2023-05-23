From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx(Mainline|Quic): 1.25.0
Date: Tue, 23 May 2023 17:10:20 +0000
Message-ID: <233646.c1559842110@nixpkgs.nixlore.dev>
In-Reply-To: <233646@nixpkgs.nixlore.dev>
References: <233646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233646#issuecomment-1559842110
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I periodically update `quictls` package. OpenSSL 3.1 does not support QUIC. Judging by roadmap they plan to fully implement the protocol by version 3.4.
