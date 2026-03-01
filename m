From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: clickhouse database gets very big
Date: Sun, 01 Mar 2026 02:22:14 +0000
Message-ID: <196935.c3978883484@nixpkgs.nixlore.dev>
In-Reply-To: <196935@nixpkgs.nixlore.dev>
References: <196935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196935#issuecomment-3978883484
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps we can add some reasonable default values
> 
> Sadly - not really possible to diverge from the upstream defaults; some users might actually find having a query log useful.

Sure, but would they rather opt in to that? So far all plausible configurations I've seen have worked around running out of disk space.
