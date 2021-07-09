From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: 4.2.0 -> 4.3.0; adopt
Date: Fri, 09 Jul 2021 10:13:13 +0000
Message-ID: <129687.c877076030@nixpkgs.nixlore.dev>
In-Reply-To: <129687@nixpkgs.nixlore.dev>
References: <129687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129687#issuecomment-877076030
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you expect that to be particularly hard?  In 96d50327bc590822210fae445fa6f3261a8f4642 you say

> This also switches to cmake to simplify the patch.

But I'm curious why it would be simpler with CMake than autotools?
