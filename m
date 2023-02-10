From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Fri, 10 Feb 2023 13:49:44 +0000
Message-ID: <215408.c1425837698@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1425837698
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Why/how has sysroot regressed over the past \<whatever timeframe\>? Should we be adding this to rustc's `passthru.tests` to avoid this in the future? (I admittedly don't know too much about this and its history, apologies.)
