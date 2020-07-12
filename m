From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: 0.10.0 -> 0.10.3, enable same features as upstream
Date: Sun, 12 Jul 2020 20:01:55 +0000
Message-ID: <89668.c657268389@nixpkgs.nixlore.dev>
In-Reply-To: <89668@nixpkgs.nixlore.dev>
References: <89668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89668#issuecomment-657268389
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be noted perhaps that without this PR lnd is broken because the current version is incompatible with the bitcoind version in master (0.20).
