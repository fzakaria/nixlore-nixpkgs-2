From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin: 79.0b7 -> 80.0b5
Date: Mon, 10 Aug 2020 12:11:24 +0000
Message-ID: <95023.c671317997@nixpkgs.nixlore.dev>
In-Reply-To: <95023@nixpkgs.nixlore.dev>
References: <95023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95023#issuecomment-671317997
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd leave that for a separate PR though as it works fine without and the change would affect packages other than `firefox-beta-bin`; `dropbox` apparently being one of them.
