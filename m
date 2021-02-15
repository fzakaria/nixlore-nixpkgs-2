From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: link PCRE2 dynamically
Date: Mon, 15 Feb 2021 09:21:48 +0000
Message-ID: <113178.r590290499@nixpkgs.nixlore.dev>
In-Reply-To: <113178@nixpkgs.nixlore.dev>
References: <113178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113178#pullrequestreview-590290499
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and tested locally :+1: 
Also confirmed with `readelf -d` that `libpcre2-8.so.0` is no dynamically linked.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
