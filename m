From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libqmi: 1.26.10 -> 1.28.0
Date: Sat, 06 Mar 2021 22:44:46 +0000
Message-ID: <115023.r605793499@nixpkgs.nixlore.dev>
In-Reply-To: <115023@nixpkgs.nixlore.dev>
References: <115023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115023#pullrequestreview-605793499
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog looks okay:

- https://lists.freedesktop.org/archives/libqmi-devel/2021-February/003552.html
- https://lists.freedesktop.org/archives/libqmi-devel/2021-March/003554.html

Had to add new dependency on QRTR.

Also cleaned up the expression a bit while at it.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
