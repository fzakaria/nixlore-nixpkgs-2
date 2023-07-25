From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Tue, 25 Jul 2023 15:19:08 +0000
Message-ID: <174634.c1650044508@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1650044508
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to object to removing yate since you can also build it without a gui and it's a quite handy sip server. I can open a pr in the next few days removing gui support so we just build the sip-server. The recently-ish moved to github so the package should be updated anyways, I can also take over maintainer-ship since the c3voc is using the package and I'm active there.
