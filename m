From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Wed, 24 Jun 2020 23:16:21 +0000
Message-ID: <90645.c649122111@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-649122111
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Sorry never mind, I tried building it directly from master and it seems to be fixed.

However, it looks like the fix was submitted 5 months ago (8f6882bb4cf), is there a reason why the hydra cache for https://nixos.org/channels/nixos-unstable would still be out of date?
