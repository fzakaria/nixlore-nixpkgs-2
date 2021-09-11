From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see the documentation in Evince
Date: Sat, 11 Sep 2021 19:11:20 +0000
Message-ID: <137269.c917459232@nixpkgs.nixlore.dev>
In-Reply-To: <137269@nixpkgs.nixlore.dev>
References: <137269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137269#issuecomment-917459232
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the code:

https://github.com/GNOME/evince/blob/813fa1ca5067e54aacbe46f289fd3073bf8a8ec7/shell/ev-window.c#L4156-L4160

Might also be MIME type association problem.
