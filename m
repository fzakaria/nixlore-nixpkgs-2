From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Sun, 31 Oct 2021 13:49:19 +0000
Message-ID: <133495.c955704504@nixpkgs.nixlore.dev>
In-Reply-To: <133495@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#issuecomment-955704504
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke one `mrsh` test: https://hydra.nixos.org/build/155384906 (`bash` changed behaviour).
