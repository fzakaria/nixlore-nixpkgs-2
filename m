From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] varnish: use jemalloc instead of glibc's malloc on linux.
Date: Fri, 07 Jan 2022 17:53:58 +0000
Message-ID: <153878.r846851836@nixpkgs.nixlore.dev>
In-Reply-To: <153878@nixpkgs.nixlore.dev>
References: <153878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153878#pullrequestreview-846851836
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 153878 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  5 packages built:

- collectd
- collectd-data
- prometheus-varnish-exporter
- varnish
- varnish60

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
