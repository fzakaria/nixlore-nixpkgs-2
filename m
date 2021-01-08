From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Fri, 08 Jan 2021 08:46:01 +0000
Message-ID: <105815.c756629650@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-756629650
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clj-kondo` and `babashka` should now compile on darwin also. `graalvm11-ce` seemed to have compiled even before my last two commits, so I think something might be wrong with your bot/script @SuperSandro2000 (also there are no logs now).
