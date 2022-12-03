From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer installed by rustup not in path
Date: Sat, 03 Dec 2022 09:46:25 +0000
Message-ID: <204208.c1336124514@nixpkgs.nixlore.dev>
In-Reply-To: <204208@nixpkgs.nixlore.dev>
References: <204208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204208#issuecomment-1336124514
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is [a known deficiency of current rustup](https://blog.rust-lang.org/2022/09/22/Rust-1.64.0.html#rust-analyzer-is-now-available-via-rustup) that's expected to get fixed on their end soon. I don't think this is a nixpkgs problem.
