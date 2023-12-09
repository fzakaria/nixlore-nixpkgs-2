From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 09 Dec 2023 15:51:25 +0000
Message-ID: <234470.c1848445486@nixpkgs.nixlore.dev>
In-Reply-To: <234470@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#issuecomment-1848445486
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can give a shot making `postgresql.lib` be `libpq` only. That would solve the `postgresql_latest.lib` compatibility issue, right?
