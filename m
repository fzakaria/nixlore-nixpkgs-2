From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.67.0 -> 1.68.0
Date: Tue, 27 Sep 2022 18:39:54 +0000
Message-ID: <193200.c1259906307@nixpkgs.nixlore.dev>
In-Reply-To: <193200@nixpkgs.nixlore.dev>
References: <193200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193200#issuecomment-1259906307
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt please note that the backport won't work as-is because you'll need to also backport the matrix-common update. Do you want to take care of that? Otherwise I'll try to do it in the next days at some time.
