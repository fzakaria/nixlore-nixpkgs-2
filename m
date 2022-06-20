From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: make riscv{32,64}-embedded soft-float by default
Date: Mon, 20 Jun 2022 20:13:47 +0000
Message-ID: <178140.c1160812909@nixpkgs.nixlore.dev>
In-Reply-To: <178140@nixpkgs.nixlore.dev>
References: <178140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178140#issuecomment-1160812909
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should be an issue, and would only effect the firmware part of my PR, which if needed I can just explicitly define what I want there.
We do need a clear way to build hard-float programs, like NickCao says though.
