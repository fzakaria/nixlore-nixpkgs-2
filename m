From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Mon, 13 Feb 2023 19:30:56 +0000
Message-ID: <215336.c1428535512@nixpkgs.nixlore.dev>
In-Reply-To: <215336@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336#issuecomment-1428535512
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am right now building 7.1 against OpenSSL, which seems to be the recommended implementation from upstream. I'm all for not depending on unsupported and vulnerable dependencies, but I am not sure my PR is going to help your initiative; for that, I think the only solution is to patch 6.1 or drop it, as you say in your issue.
