From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: refactor and add 0.35.1
Date: Tue, 17 Nov 2020 05:57:59 +0000
Message-ID: <103987.c728704981@nixpkgs.nixlore.dev>
In-Reply-To: <103987@nixpkgs.nixlore.dev>
References: <103987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103987#issuecomment-728704981
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please drop the `shards_0_11_1` attribute and have `shards_0_11` point at 0.11.1

It's just added maintenance otherwise.
