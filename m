From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg/lolcat-rs
Date: Mon, 02 Oct 2023 05:05:52 +0000
Message-ID: <258479.c1742405333@nixpkgs.nixlore.dev>
In-Reply-To: <258479@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479#issuecomment-1742405333
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree about having too many lolcats. https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md says the following:

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

https://github.com/ur0/lolcat repository on GitHub has 87 stars, and https://lib.rs/crates/lolcat counts 3 downloads per day from crates.io. It's also packaged on AUR by two different people: https://aur.archlinux.org/packages/rust-lolcat-git and https://aur.archlinux.org/packages/lolcat-rs. I think it's reasonable to expect that more than 5 people would use this.

I don't see this specific package as too niche for nixpkgs.
