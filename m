From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Sun, 09 Jul 2023 05:32:34 +0000
Message-ID: <241951.c1627611621@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1627611621
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I bet I know what’s happening. It’s not getting patched during the Darwin stdenv build. 😑

I’ll see what I can do to fix it.
