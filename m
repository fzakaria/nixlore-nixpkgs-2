From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.1.16 -> 1.1.17
Date: Wed, 14 Jul 2021 12:35:51 +0000
Message-ID: <130051.c879853813@nixpkgs.nixlore.dev>
In-Reply-To: <130051@nixpkgs.nixlore.dev>
References: <130051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130051#issuecomment-879853813
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually `pyfuse3` is introduced in this pr. We can make it conditional I guess. Can you confirm removing it fixes the eval error?
