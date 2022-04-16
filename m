From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 100.0.4896.88 -> 100.0.4896.127
Date: Sat, 16 Apr 2022 21:01:56 +0000
Message-ID: <168794.c1100754246@nixpkgs.nixlore.dev>
In-Reply-To: <168794@nixpkgs.nixlore.dev>
References: <168794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168794#issuecomment-1100754246
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the update script next time. The `chromiumBeta` update was already in the `master` branch (https://github.com/NixOS/nixpkgs/pull/168717) but 100.0.4896.127 wasn't yet available when I ran the script (Google's CI job for releasing the tarball is pretty slow sometimes...).
