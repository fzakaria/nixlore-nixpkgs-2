From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnome-keyring` leaves `SSH_AUTH_SOCK` unset
Date: Sat, 01 Oct 2022 20:29:43 +0000
Message-ID: <193835.c1264473399@nixpkgs.nixlore.dev>
In-Reply-To: <193835@nixpkgs.nixlore.dev>
References: <193835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193835#issuecomment-1264473399
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe? My only doubt is that it used to work without issue, which doesn't sound like what that comment describes. Furthermore, `gnome-keyring` does unlock, it just fails to set the environment variable.
