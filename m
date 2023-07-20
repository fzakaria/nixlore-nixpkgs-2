From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.5+k3s1 -> 1.26.6+k3s1
Date: Thu, 20 Jul 2023 15:34:52 +0000
Message-ID: <242272.c1644148129@nixpkgs.nixlore.dev>
In-Reply-To: <242272@nixpkgs.nixlore.dev>
References: <242272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242272#issuecomment-1644148129
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, the backport failed because https://github.com/NixOS/nixpkgs/pull/242293 isn't merged yet.

I'll cherry-pick this commit onto that branch too.
