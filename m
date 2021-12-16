From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elk7: 7.11.1 -> 7.16.1, 6.8.3 -> 6.8.21 + add filebeat module and tests
Date: Thu, 16 Dec 2021 16:39:43 +0000
Message-ID: <150879.c995987038@nixpkgs.nixlore.dev>
In-Reply-To: <150879@nixpkgs.nixlore.dev>
References: <150879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150879#issuecomment-995987038
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Did you do a "squash and merge"? All the commits were squashed, PGP signatures removed and author replaced. This messes up the history, makes backporting harder and, in this case, combined unrelated changes into one commit. I fixed it in #150979, so no worries, but if you want stuff squashed in other PRs, just tell the author :)
