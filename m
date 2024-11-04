From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd tooling does not pull in .link files defined packages
Date: Mon, 04 Nov 2024 06:14:21 +0000
Message-ID: <105689.c2453894738@nixpkgs.nixlore.dev>
In-Reply-To: <105689@nixpkgs.nixlore.dev>
References: <105689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105689#issuecomment-2453894738
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file currently turns up in `/etc/systemd/networking`! 
![image](https://github.com/user-attachments/assets/932eb353-2c0a-4db4-8dca-2a49eb151932)

So this issue can be closed I think.
Sadly it is leading to a new issue: https://github.com/NixOS/nixpkgs/issues/353583
