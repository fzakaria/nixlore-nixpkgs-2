From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 05 Oct 2023 23:23:46 +0000
Message-ID: <216245.c1749786154@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1749786154
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I think the PR is just about ready to get merged into nixpkgs! Other than the howdy-gtk still segmentation faulting when I add a new face, it lets me setup howdy at the very least in the gui. There's still the [present issue with the desktop icon not pointing to the gtk app correctly](https://github.com/NixOS/nixpkgs/pull/216245/files#diff-bcaa219057708d320a5e12e76453b8725be5fe6585932141ce27cfb55de4c68cR54). Other than those issues, both packages work thus far.
