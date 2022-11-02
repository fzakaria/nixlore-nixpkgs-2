From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: reload instead of restarting
Date: Wed, 02 Nov 2022 11:58:49 +0000
Message-ID: <194811.c1300217611@nixpkgs.nixlore.dev>
In-Reply-To: <194811@nixpkgs.nixlore.dev>
References: <194811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194811#issuecomment-1300217611
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if a reload properly reconfigures everything necessary.

Did you see https://github.com/systemd/systemd/pull/13452#issuecomment-570362505 ?
