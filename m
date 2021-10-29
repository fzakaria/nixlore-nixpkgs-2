From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsystemtap: 4.6 -> 5.0
Date: Fri, 29 Oct 2021 10:57:53 +0000
Message-ID: <143389.c954649883@nixpkgs.nixlore.dev>
In-Reply-To: <143389@nixpkgs.nixlore.dev>
References: <143389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143389#issuecomment-954649883
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing depending on `libsystemtap` atm is https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/servers/scylladb/default.nix, which I haven't attempted building in a while but will give it a try
