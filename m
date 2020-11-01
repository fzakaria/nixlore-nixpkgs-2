From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ovito: 3.0.0 -> 3.3.1
Date: Sun, 01 Nov 2020 18:53:38 +0000
Message-ID: <102250.r521250538@nixpkgs.nixlore.dev>
In-Reply-To: <102250@nixpkgs.nixlore.dev>
References: <102250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102250#pullrequestreview-521250538
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would much rather have the python interpreter parameterized

in all-packages, i would would just do `python = python3;`
