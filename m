From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sun, 20 Nov 2022 21:28:26 +0000
Message-ID: <193912.c1321247413@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1321247413
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `60-steam-*` rules in your `/etc/udev/rules.d`? 
I will try to copy those rules to my other machine tomorrow and bisect the correct rule.
