From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 20.3.1
Date: Mon, 21 Dec 2020 20:33:18 +0000
Message-ID: <107339.c749183073@nixpkgs.nixlore.dev>
In-Reply-To: <107339@nixpkgs.nixlore.dev>
References: <107339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107339#issuecomment-749183073
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually the update went in with https://github.com/NixOS/nixpkgs/pull/105817 a few days ago, but the `unstable` channel is currently blocked due to `systemd` issues..
**edit**: actually not just the channel, ppl are working on fixing things in `staging-next` currently, so mesa will have to wait for that + another round of `staging` -> `staging-next`
