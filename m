From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbazaar-client: 2.4.9 -> 2.4.10
Date: Mon, 25 Jan 2021 16:23:11 +0000
Message-ID: <110521.r575568074@nixpkgs.nixlore.dev>
In-Reply-To: <110521@nixpkgs.nixlore.dev>
References: <110521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110521#pullrequestreview-575568074
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 110521"`. The package builds fine. I tried the executable and it launches fine. However I did not test past the server configuration.

Would be nice in the future to base on the .tar.gz package instead of the .deb. But anyways that is a nice to have.

Reviewed-by: dasj19 <dasj19@users.noreply.github.com>
