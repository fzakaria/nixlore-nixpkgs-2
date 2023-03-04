From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: remove -lgcc from NIX_LDFLAGS
Date: Sat, 04 Mar 2023 09:35:34 +0000
Message-ID: <219425.c1454678512@nixpkgs.nixlore.dev>
In-Reply-To: <219425@nixpkgs.nixlore.dev>
References: <219425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219425#issuecomment-1454678512
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been temporarily resolved via a bootstrap file update (#207135).

Of course, #209870 is still needed to fully resolve #201254, as the issue may occur in a different form in future GCC updates.
