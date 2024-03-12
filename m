From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no linuxKernel.packages.linux_latest
Date: Tue, 12 Mar 2024 20:45:01 +0000
Message-ID: <260636.c1992545606@nixpkgs.nixlore.dev>
In-Reply-To: <260636@nixpkgs.nixlore.dev>
References: <260636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260636#issuecomment-1992545606
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't know how to phrase it any better than i did in the original description at the top here :(
the alias for the latest kernel, `linuxKernel.packages.linux_latest` does not exist

you pointed out `linuxPackages_latest`, and i'm using that now,
but i think the `linuxKernel.packages` set should have an alias to the latest kernel as well,
or one of these two to be deprecated, if they're indeed equivalent
