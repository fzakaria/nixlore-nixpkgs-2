From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix missing gschema settings
Date: Mon, 13 Dec 2021 13:01:12 +0000
Message-ID: <106711.c992453583@nixpkgs.nixlore.dev>
In-Reply-To: <106711@nixpkgs.nixlore.dev>
References: <106711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106711#issuecomment-992453583
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using i3 and also could not replicate the issue. I used to have the `XDG_DATA_DIRS` fix on my zsh profile since this issue also affected other apps, but I don't anymore and didn't have problems opening the file picker on Ledger Live. @asymmetric if you can't replicate it either then we can probably close this.
