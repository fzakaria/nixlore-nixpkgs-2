From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Wed, 13 Oct 2021 16:09:55 +0000
Message-ID: <141521.c942460315@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-942460315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [most pronounced jump](https://hydra.nixos.org/build/137248127) from Feb 19, that was probably caused by bcfd64fc1a243072e933b6dde9b842ae02fa2aa0. Other bumps look mostly like incremental changes from updates (samba/linux/pipewire).
