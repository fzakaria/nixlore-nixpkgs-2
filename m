From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmldoc: 1.9.12 -> 1.9.13
Date: Sat, 18 Dec 2021 14:44:01 +0000
Message-ID: <149228.r835779054@nixpkgs.nixlore.dev>
In-Reply-To: <149228@nixpkgs.nixlore.dev>
References: <149228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149228#pullrequestreview-835779054
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `htmldoc --webpage -f output.pdf random-site.html`, works for me on x86_64-linux

Already failed to build on x86_64-darwin:
https://hydra.nixos.org/job/nixpkgs/trunk/htmldoc.x86_64-darwin

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
