From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Translation missing from certain Cinnamon components
Date: Sat, 22 May 2021 21:45:27 +0000
Message-ID: <121307.c846467253@nixpkgs.nixlore.dev>
In-Reply-To: <121307@nixpkgs.nixlore.dev>
References: <121307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121307#issuecomment-846467253
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my PR and patched the locale in some places

The display settings and the floppy disk still aren't translated, but I guess that's for another time.

You can apply the patches to your local nixpkgs (in case you use a fork) or use `https://github.com/mkg20001/nixpkgs/archive/cinnamonlocale.tar.gz` as a channel temporarily to get everything translated

![image](https://user-images.githubusercontent.com/7735145/119241544-80a86300-bb57-11eb-974f-0c48ab4c4fac.png)
