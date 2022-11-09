From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparrow: 1.6.5 -> 1.7.0
Date: Wed, 09 Nov 2022 14:43:44 +0000
Message-ID: <186508.c1308869894@nixpkgs.nixlore.dev>
In-Reply-To: <186508@nixpkgs.nixlore.dev>
References: <186508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186508#issuecomment-1308869894
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the openjdk version you use seem to be insecure, so `NIXPKGS_ALLOW_INSECURE=1` was needed for evaluation
