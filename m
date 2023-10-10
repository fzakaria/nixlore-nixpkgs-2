From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: path '/nix/store/52k8rqihijagzc2lkv17f4lw9kmh4ki6-gnugrep-3.11-info' is not valid
Date: Tue, 10 Oct 2023 20:52:35 +0000
Message-ID: <260288.c1756229513@nixpkgs.nixlore.dev>
In-Reply-To: <260288@nixpkgs.nixlore.dev>
References: <260288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260288#issuecomment-1756229513
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried changing this line https://github.com/MobSenpai/dotfiles/blob/f9d579a0cdca6ed6eec35af9e5faca292e9e9c76/hosts/shared/nix.nix#L44 to pkgs.nixVersions.nix_2_17
but it didn't work

> Not use 2.18. For about a week now unstable has reverted nixUnstable to be 2.17.
