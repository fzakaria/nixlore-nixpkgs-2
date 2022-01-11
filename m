From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q4.2 -> 2021.Q4.3
Date: Tue, 11 Jan 2022 14:10:59 +0000
Message-ID: <153339.c1010001011@nixpkgs.nixlore.dev>
In-Reply-To: <153339@nixpkgs.nixlore.dev>
References: <153339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153339#issuecomment-1010001011
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MelleB, the unstable branch/channel is automated. Once the needed tests are passing for a certain commit on `master`, `nixos-unstable` is updated. This usually takes a few days. The fixup commit missed the last updated by a few hours, so it will be part of the next update.
See also https://status.nixos.org for when branches get updated (the last updated `a day ago` for nixos-unstable means the channel was updated a day ago. The commit it was updated to is from two days ago).
