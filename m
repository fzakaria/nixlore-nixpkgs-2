From: "karlprieb" <karlprieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.7.1.4 -> 0.7.3.1
Date: Wed, 12 Jul 2023 14:43:01 +0000
Message-ID: <242739.c1632658981@nixpkgs.nixlore.dev>
In-Reply-To: <242739@nixpkgs.nixlore.dev>
References: <242739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242739#issuecomment-1632658981
X-GitHub-Login: karlprieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that. As I tested with a bigger key I didn't notice the issue.

I like the idea of a `preStart` key length check and I'll try to implement it and update docs and test key this weekend.
