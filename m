From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.aiohttp: 3.7.4 -> 3.7.4.post0
Date: Mon, 08 Mar 2021 02:12:28 +0000
Message-ID: <115351.c792412463@nixpkgs.nixlore.dev>
In-Reply-To: <115351@nixpkgs.nixlore.dev>
References: <115351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115351#issuecomment-792412463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last staging-next cycle broke over 10k packages.

https://hydra.nixos.org/jobset/nixpkgs/staging-next/evals

Like werkzeug-1.0.1 which breaks due to the pytest upgrade. So this change is the least of my worries.
