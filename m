From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rename incorrectly named vim Dracula plugin
Date: Fri, 21 Aug 2020 08:05:49 +0000
Message-ID: <95371.c678105315@nixpkgs.nixlore.dev>
In-Reply-To: <95371@nixpkgs.nixlore.dev>
References: <95371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95371#issuecomment-678105315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can see there's a similar example:
```
gruvbox-community/gruvbox as gruvbox-community
```
I would just edit it to say:
```
dracula/vim as dracula-vim
```
and then re-run the update.py
