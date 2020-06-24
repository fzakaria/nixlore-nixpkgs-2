From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Wed, 24 Jun 2020 23:08:58 +0000
Message-ID: <90645.c649119705@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-649119705
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I'm running into this problem too. It looks like lutris already uses `wrapGAppsHook` could it possibly be missing something else?
