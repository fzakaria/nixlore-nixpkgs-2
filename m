From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "syncthing: pin to go 1.14"
Date: Sat, 20 Feb 2021 18:27:30 +0000
Message-ID: <98690.c782728509@nixpkgs.nixlore.dev>
In-Reply-To: <98690@nixpkgs.nixlore.dev>
References: <98690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98690#issuecomment-782728509
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The syncthing release on 20.09 is too old, we can backport the syncthing updates, but idk if we just want to pick 1.9.0 or all the way up to current. See #113809
