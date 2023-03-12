From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Fix invalid desktop files
Date: Sun, 12 Mar 2023 15:35:37 +0000
Message-ID: <220694.c1465229705@nixpkgs.nixlore.dev>
In-Reply-To: <220694@nixpkgs.nixlore.dev>
References: <220694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220694#issuecomment-1465229705
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this looks at least no worse than before, and _in the wrapper_ we can iterate cheaply on how the loops are done…
