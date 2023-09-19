From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: init at unstable-2023-08-08
Date: Tue, 19 Sep 2023 21:07:00 +0000
Message-ID: <255808.r1634179013@nixpkgs.nixlore.dev>
In-Reply-To: <255808@nixpkgs.nixlore.dev>
References: <255808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255808#pullrequestreview-1634179013
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building and working for me.

Instead of downloading all of them, I think it would be nice if you could specify the theme like you can in these other catppuccin SDDM PRs: https://github.com/NixOS/nixpkgs/pull/234800 https://github.com/NixOS/nixpkgs/pull/240990

Example: https://github.com/NixOS/nixpkgs/blob/6bd255dee330bf4b198a7b98d8bf73cd374ee920/pkgs/data/themes/catppuccin-sddm/default.nix#L4

The other options you have are great. I just think it would be best if there was a melding of all three of these PRs!
