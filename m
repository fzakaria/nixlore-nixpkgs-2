From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.733 -> 1.1.819
Date: Tue, 23 May 2023 10:58:30 +0000
Message-ID: <229860.c1559059992@nixpkgs.nixlore.dev>
In-Reply-To: <229860@nixpkgs.nixlore.dev>
References: <229860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229860#issuecomment-1559059992
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably an update PR isn't dead because it's still an update, just not the latest.

People are always welcome to submit fresh PRs & ryujinx should be trivial to update due to the update script - `nix-shell ./maintainers/scripts/update.nix --argstr package ryujinx`

---

There was an issue when running the script, I think my laptop went to sleep. If there are any issues with the update ofborg should pick them up
