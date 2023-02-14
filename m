From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.39.1 -> 2.39.2
Date: Tue, 14 Feb 2023 20:40:19 +0000
Message-ID: <216373.c1430345995@nixpkgs.nixlore.dev>
In-Reply-To: <216373@nixpkgs.nixlore.dev>
References: <216373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216373#issuecomment-1430345995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git causes roughly 20k rebuilds on each darwin and closer to 30k on each linux.

Probably too hefty for master.
