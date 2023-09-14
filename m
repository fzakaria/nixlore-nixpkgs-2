From: "wigust" <wigust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Thu, 14 Sep 2023 02:25:59 +0000
Message-ID: <254328.c1718653888@nixpkgs.nixlore.dev>
In-Reply-To: <254328@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#issuecomment-1718653888
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this package heavily in a container (builded with dockerTools.buildLayeredImage).  Also, I tested that ./result/bin/tmuxifier (create session and window, starting session) works as expected.
