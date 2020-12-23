From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus: 2.22.2 -> 2.23.0
Date: Wed, 23 Dec 2020 18:00:02 +0000
Message-ID: <107469.c750410909@nixpkgs.nixlore.dev>
In-Reply-To: <107469@nixpkgs.nixlore.dev>
References: <107469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107469#issuecomment-750410909
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't have a strong opinion about backporting the version update, at least b33b086 should be ported to stable as this fixes the `--version` output.
