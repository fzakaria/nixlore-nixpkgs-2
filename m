From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.osmpythontools: 0.2.9 -> 0.3.0
Date: Sat, 13 Feb 2021 20:02:54 +0000
Message-ID: <113032.r589992280@nixpkgs.nixlore.dev>
In-Reply-To: <113032@nixpkgs.nixlore.dev>
References: <113032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113032#pullrequestreview-589992280
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please update `license = licenses.gpl3;`? `gpl3` is obsolete, please use `gpl3Only` or `gpl3Plus`.
