From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Wed, 07 Dec 2022 21:32:42 +0000
Message-ID: <202658.c1341624005@nixpkgs.nixlore.dev>
In-Reply-To: <202658@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#issuecomment-1341624005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we should set meta.hydraPlatforms to an empty list because it will likely also time out on hydra.
