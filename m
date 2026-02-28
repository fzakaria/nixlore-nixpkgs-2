From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: clickhouse database gets very big
Date: Sat, 28 Feb 2026 00:09:27 +0000
Message-ID: <196935.c3975804599@nixpkgs.nixlore.dev>
In-Reply-To: <196935@nixpkgs.nixlore.dev>
References: <196935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196935#issuecomment-3975804599
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we can add some reasonable default values

Sadly - not really possible to diverge from the upstream defaults; some users might actually find having a query log useful.
