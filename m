From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Set XDG_CURRENT_DESKTOP=sway
Date: Tue, 11 May 2021 19:23:55 +0000
Message-ID: <122602.c839040903@nixpkgs.nixlore.dev>
In-Reply-To: <122602@nixpkgs.nixlore.dev>
References: <122602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122602#issuecomment-839040903
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed that setting `XDG_SESSION_TYPE=wayland` is no longer necessary. Tested this manually.
