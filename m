From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37: 3.7.15 -> 3.7.16; python38: 3.8.15 -> 3.8.16; python311: 3.11.0 -> 3.11.1
Date: Wed, 07 Dec 2022 02:35:46 +0000
Message-ID: <204893.c1340293212@nixpkgs.nixlore.dev>
In-Reply-To: <204893@nixpkgs.nixlore.dev>
References: <204893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204893#issuecomment-1340293212
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unrpa depends on xdis, and xdis is eternally broken with every new python version.
