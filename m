From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixUnstable: 2.4pre20201102_550e11f -> 2.4pre20201105_387f824
Date: Sun, 08 Nov 2020 13:38:37 +0000
Message-ID: <102932.c723578573@nixpkgs.nixlore.dev>
In-Reply-To: <102932@nixpkgs.nixlore.dev>
References: <102932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102932#issuecomment-723578573
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So just realized that with a nix-daemon on latest nix master (i.e. this revision) all started builds stall, even without Hydra making a rollback to a previous configuration necessary.

Hence :-1: on merging this.
