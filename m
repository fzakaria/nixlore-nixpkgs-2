From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Wed, 31 May 2023 12:28:25 +0000
Message-ID: <196280.c1570144105@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1570144105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installing via `programs.partition-manager.enable = true;` didn't solve it for me. I used to get the same issue OP described, at this point it just segfaults.
> 
> If more options are required, it's still not documented anywhere.

No, there shouldn't be more required. Please try restarting to see if that fixes maybe some qt problems or so.
