From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss package: setup missing out of the box
Date: Wed, 17 May 2023 15:48:43 +0000
Message-ID: <199299.c1551643546@nixpkgs.nixlore.dev>
In-Reply-To: <199299@nixpkgs.nixlore.dev>
References: <199299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199299#issuecomment-1551643546
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the comment  
this was really helpful :)   

this is what I ended up using: `sudo -u tt_rss php /var/lib/tt-rss/www/update.php --update-schema`
