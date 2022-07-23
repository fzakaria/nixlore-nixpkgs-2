From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Sat, 23 Jul 2022 12:34:06 +0000
Message-ID: <179396.c1193118311@nixpkgs.nixlore.dev>
In-Reply-To: <179396@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#issuecomment-1193118311
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, we may want to consider getting rid of the linux bcachefs testing package and waiting for it to go into mainline.
AFAIK all the other bcachefs stuff (bcachefs-tools, tests, tasks) is fine, but it seems to be near-impossible to continue supporting this.
