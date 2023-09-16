From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 3.1.1 -> 4.0.0, fix update script
Date: Sat, 16 Sep 2023 15:14:53 +0000
Message-ID: <255431.c1722251031@nixpkgs.nixlore.dev>
In-Reply-To: <255431@nixpkgs.nixlore.dev>
References: <255431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255431#issuecomment-1722251031
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. The commit with the update will have to be back-ported to 23.05.
(No automatic backport of the other commit fixing the update script though).
