From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.5.2 -> 3.5.3
Date: Mon, 15 Jun 2020 15:07:23 +0000
Message-ID: <90493.c644192508@nixpkgs.nixlore.dev>
In-Reply-To: <90493@nixpkgs.nixlore.dev>
References: <90493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90493#issuecomment-644192508
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me:
```
Jun 15 17:06:07 nixos postfix/master[85020]: daemon started -- version 3.5.3, configuration /etc/postfix
Jun 15 17:06:07 nixos systemd[1]: Started Postfix mail server.
```
