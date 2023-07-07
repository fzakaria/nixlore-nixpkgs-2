From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitterentropy: 3.3.1 -> 3.4.1
Date: Fri, 07 Jul 2023 13:49:11 +0000
Message-ID: <241671.r1518948446@nixpkgs.nixlore.dev>
In-Reply-To: <241671@nixpkgs.nixlore.dev>
References: <241671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241671#pullrequestreview-1518948446
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good, rng-tools is expected to fail because of the version miss merge and should be fine after a rebase since #241685 is already merged, right?
