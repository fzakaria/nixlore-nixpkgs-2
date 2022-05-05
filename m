From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.1.1 -> 6.1.2
Date: Thu, 05 May 2022 17:16:49 +0000
Message-ID: <171565.c1118851376@nixpkgs.nixlore.dev>
In-Reply-To: <171565@nixpkgs.nixlore.dev>
References: <171565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171565#issuecomment-1118851376
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `HGMODULEPOLICY=rust+c` allows the test to pass.
