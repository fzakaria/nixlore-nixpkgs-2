From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix plugin path discovery for Qt 6
Date: Fri, 09 Jun 2023 03:33:07 +0000
Message-ID: <236770.c1583914978@nixpkgs.nixlore.dev>
In-Reply-To: <236770@nixpkgs.nixlore.dev>
References: <236770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236770#issuecomment-1583914978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao I'm sorry. where is `qt.enable = true;` supposed to be set for this to be a resolved issue?

In your nixos configuration. Not sure if there is an equivalent in home-manager though.
