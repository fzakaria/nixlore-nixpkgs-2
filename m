From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bubblewrap doesn't work on Wayland terminals launched with a KDE shortcut
Date: Sun, 14 Aug 2022 07:37:51 +0000
Message-ID: <185582.c1214303840@nixpkgs.nixlore.dev>
In-Reply-To: <185582@nixpkgs.nixlore.dev>
References: <185582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185582#issuecomment-1214303840
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be fixed with this patch: https://github.com/kurnevsky/nixfiles/commit/4a60a78ff1519b14df6c2b1b7fe5183692e38899
