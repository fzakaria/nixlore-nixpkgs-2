From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttaenc: init at 3.4.1
Date: Fri, 04 Oct 2024 14:41:44 +0000
Message-ID: <238757.r2348252812@nixpkgs.nixlore.dev>
In-Reply-To: <238757@nixpkgs.nixlore.dev>
References: <238757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238757#pullrequestreview-2348252812
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

main concern is the merge conflict, everything else looks good though. tested the binary using `nixpkgs-review pr --checkout commit 238757` and it works.

also if you havent already, running `nixfmt` on this would be nice (though it already seems formatted)
