From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 23 Jan 2024 17:50:08 +0000
Message-ID: <216245.c1906605857@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1906605857
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @fufexan I'm not sure if you can see [the comments I made on the Files Changed page](https://github.com/NixOS/nixpkgs/pull/216245/files#diff-bcaa219057708d320a5e12e76453b8725be5fe6585932141ce27cfb55de4c68cR69), but I mentioned about there being some updates to howdy since the last commit that the pkg file pulls from. I'm not sure if updating it to the very latest commit will help anything but I do see some new changes to the cli.py file (which is the process that seems to get stuck) that may possibly fix it? Hopefully it helps 🙏🏾
