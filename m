From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Mon, 24 Apr 2023 21:24:05 +0000
Message-ID: <227890.c1520845119@nixpkgs.nixlore.dev>
In-Reply-To: <227890@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#issuecomment-1520845119
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and I also went ahead and wrote a NixOS module for this: https://github.com/NixOS/nixpkgs/pull/228002

It automatically writes appsettings during `preStart`, so it should be nicer to use.
