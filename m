From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Wed, 03 Nov 2021 19:12:02 +0000
Message-ID: <107038.c959841074@nixpkgs.nixlore.dev>
In-Reply-To: <107038@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#issuecomment-959841074
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean "retrieve the right ones". What rebase command are you running?

 ```
git pull origin master
git rebase master features/luksroot-renewkey
# fix merge conflicts (yubikey --> dev.yubikey, indentation, etc)
```
