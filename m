From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to authenticate with gpg on ssh session with initrd gpgcard option activated
Date: Thu, 10 Dec 2020 20:33:45 +0000
Message-ID: <106563.c742781630@nixpkgs.nixlore.dev>
In-Reply-To: <106563@nixpkgs.nixlore.dev>
References: <106563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106563#issuecomment-742781630
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to reiterate, again, `gpg --card-status` **is not meant or expected to work with a forwarded gpg socket**.
