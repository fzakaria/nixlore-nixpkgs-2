From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Fri, 01 Apr 2022 19:04:54 +0000
Message-ID: <128523.c1086235580@nixpkgs.nixlore.dev>
In-Reply-To: <128523@nixpkgs.nixlore.dev>
References: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523#issuecomment-1086235580
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick FYI: This is a closed issue and about swaylock so it's unlikely that anyone will reply here / see your comment. It's likely better to ask via Matrix or Discord but this isn't really a NixOS issue or something we can fix with Nixpkgs changes. The PAM configuration isn't and cannot be managed by Nix (mainly for security reasons) so this entirely depends on the configuration of the Linux distribution. Anyway, good luck ;)
