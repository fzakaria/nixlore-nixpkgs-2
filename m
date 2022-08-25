From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Harden systemd serivce
Date: Thu, 25 Aug 2022 11:25:40 +0000
Message-ID: <188174.c1227131829@nixpkgs.nixlore.dev>
In-Reply-To: <188174@nixpkgs.nixlore.dev>
References: <188174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188174#issuecomment-1227131829
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Does upstream synapse have a systemd unit? If yes, we should IMHO contribute the changes there as well.
* If more testers are needed, I can deploy this to my own synapse this afternoon. Since I'm a rather heavy user of it (including workers and all of that), this may help to identify potential regressions :)
