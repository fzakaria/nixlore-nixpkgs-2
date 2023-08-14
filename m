From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2023.1.4 -> 2023.2
Date: Mon, 14 Aug 2023 15:53:08 +0000
Message-ID: <247219.c1677600398@nixpkgs.nixlore.dev>
In-Reply-To: <247219@nixpkgs.nixlore.dev>
References: <247219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247219#issuecomment-1677600398
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the hydra builds are failing with Output Limit Exceeded: https://hydra.nixos.org/build/134334527#tabs-summary

jetbrains.rider has an unfree license, so it won't be built by Hydra. The linked build is from 2021.
