From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qca-qt5_2_3_2: drop
Date: Thu, 03 Nov 2022 23:46:17 +0000
Message-ID: <197310.r1167787720@nixpkgs.nixlore.dev>
In-Reply-To: <197310@nixpkgs.nixlore.dev>
References: <197310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197310#pullrequestreview-1167787720
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The packages that might have used this are still broken on my end, so you correctly note it's not actually used anymore. I don't even have an intel mac anymore, so the SDK being held back doesn't affect me as much as it once did -- if I can get things working on aarch and qt 5.15+, I think that's enough. In a worst case scenario, I suppose it can be re-added again down the line.

Reviewed-by: willcohen <willcohen@users.noreply.github.com>
