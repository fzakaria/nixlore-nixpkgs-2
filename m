From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix cc for pseudo-crosscompilation
Date: Tue, 18 Oct 2022 00:40:52 +0000
Message-ID: <196497.c1281667563@nixpkgs.nixlore.dev>
In-Reply-To: <196497@nixpkgs.nixlore.dev>
References: <196497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196497#issuecomment-1281667563
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like this is breaking pkgsStatic.
