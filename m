From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Wed, 11 Nov 2020 16:51:11 +0000
Message-ID: <102662.c725534896@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-725534896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This iteration was stuck on darwin's ghc timing out. I'm starting the next mass-rebuild iteration hoping that hydra will pick up the updated timeout duration because of the new drv.
