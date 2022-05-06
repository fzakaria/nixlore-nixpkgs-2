From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeBinaryWrapper: add -Wno-overlength-strings
Date: Fri, 06 May 2022 14:55:45 +0000
Message-ID: <171819.c1119710872@nixpkgs.nixlore.dev>
In-Reply-To: <171819@nixpkgs.nixlore.dev>
References: <171819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171819#issuecomment-1119710872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the `local` part makes the change invisible in child processes?  I don't know such details of (ba)sh.
