From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [gnome] Pantheon: drop dark style preference patch part 1
Date: Sat, 12 Mar 2022 15:16:20 +0000
Message-ID: <163828.c1065900480@nixpkgs.nixlore.dev>
In-Reply-To: <163828@nixpkgs.nixlore.dev>
References: <163828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163828#issuecomment-1065900480
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to ask for some help before I start bisecting the GNOME 42 PR (I guess I will give up then) :crying_cat_face:

@decathorpe Does Pantheon switchboard -> Desktop -> Dark Style works for you on random libadwaita apps on latest Fedora Rawhide?

(In the below screenshot, the VM on the right hand side is built on 6c85fd053052d9c3073973d127cf22c7b1a8797f (i.e. with GNOME 42 updates applied), and my laptop is built on nixos-unstable (i.e. without those updates))

https://user-images.githubusercontent.com/20080233/158023585-6e9ef198-ba0c-4a52-8526-7b39bf20846c.png
