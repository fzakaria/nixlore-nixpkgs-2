From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-cpufreq: init module
Date: Mon, 25 Jan 2021 14:28:26 +0000
Message-ID: <109065.c766853430@nixpkgs.nixlore.dev>
In-Reply-To: <109065@nixpkgs.nixlore.dev>
References: <109065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109065#issuecomment-766853430
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a dumb question. Why not log to stdout and let journald take care of the rotation/deleting old entries?
