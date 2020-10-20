From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: update to 3.5.0
Date: Tue, 20 Oct 2020 20:37:39 +0000
Message-ID: <97497.c713125274@nixpkgs.nixlore.dev>
In-Reply-To: <97497@nixpkgs.nixlore.dev>
References: <97497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97497#issuecomment-713125274
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually 3.7.0 is still incompatible, waiting for 3.8.0 (November)
Alternatively, I managed to compile it from recent git sources (git sources don't include some generated bootstrap sources, so we need to change compilation process a little), will publish a PR later.
