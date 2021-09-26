From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nextcloud.home on different drive than nix store
Date: Sun, 26 Sep 2021 22:24:24 +0000
Message-ID: <139469.c927382549@nixpkgs.nixlore.dev>
In-Reply-To: <139469@nixpkgs.nixlore.dev>
References: <139469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139469#issuecomment-927382549
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally they don't recommend storing state in `/home`. Was there specific requirements that make this an ideal spot for you?
