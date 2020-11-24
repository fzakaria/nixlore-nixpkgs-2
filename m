From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: unmark broken
Date: Tue, 24 Nov 2020 17:43:42 +0000
Message-ID: <104572.c733134317@nixpkgs.nixlore.dev>
In-Reply-To: <104572@nixpkgs.nixlore.dev>
References: <104572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104572#issuecomment-733134317
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the `gtk3` dependency is optional. I would guess it's used to provide a system file chooser dialog and the rest is done using some java libraries.
