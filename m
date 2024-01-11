From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Thu, 11 Jan 2024 08:10:03 +0000
Message-ID: <218061.c1886583241@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1886583241
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @katyo please go to `/var/lib/photoprism` and try the `photoprism-manage`. But I did not use it for a long time.

I already tried that but it does not works for me.
Mariadb rejects connection from 'photoprism'@'localhost' because I run it not as a 'photoprism' user (root or myself).
