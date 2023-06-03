From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Sat, 03 Jun 2023 20:57:22 +0000
Message-ID: <234814.c1575191974@nixpkgs.nixlore.dev>
In-Reply-To: <234814@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#issuecomment-1575191974
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be all good now. Applied @lilyinstarlight's suggestion wrt pruning, and fixed the weird Darwin build error we saw in CI.
