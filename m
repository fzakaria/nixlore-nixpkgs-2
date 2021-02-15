From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Mon, 15 Feb 2021 11:23:31 +0000
Message-ID: <108835.c779157145@nixpkgs.nixlore.dev>
In-Reply-To: <108835@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#issuecomment-779157145
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a tiny workaround for the compile errors caused by that regression in Wine 6.2 here: https://github.com/robbert-vdh/yabridge/commit/c29bc59059b5d5000ce1f660a42bdb624b5925c9 It might be a good idea to compile from that commit instead of from the 3.0.0 tag! There have been no other changes since version 3.0.0.
