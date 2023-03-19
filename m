From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iir1: fix package name
Date: Sun, 19 Mar 2023 09:38:40 +0000
Message-ID: <221942.c1475177402@nixpkgs.nixlore.dev>
In-Reply-To: <221942@nixpkgs.nixlore.dev>
References: <221942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221942#issuecomment-1475177402
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is a package rename, it needs an alias, but I'd suggest to add it as throw only (not really alias). Just to warn if someone may be using this package on their environment.
