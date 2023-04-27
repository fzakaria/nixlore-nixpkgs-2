From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xurls: 2.4.0 -> 2.5.0
Date: Thu, 27 Apr 2023 13:24:39 +0000
Message-ID: <228522.c1525692149@nixpkgs.nixlore.dev>
In-Reply-To: <228522@nixpkgs.nixlore.dev>
References: <228522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228522#issuecomment-1525692149
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me:
```
❯ echo "Do gophers live in http://golang.org?" | /nix/store/yw9634rp2dnhqap94fv25925jqps4krr-xurls-2.5.0/bin/xurls
http://golang.org
```
