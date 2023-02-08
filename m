From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallabag: 2.5.3 -> 2.5.4
Date: Wed, 08 Feb 2023 14:29:29 +0000
Message-ID: <215192.c1422687078@nixpkgs.nixlore.dev>
In-Reply-To: <215192@nixpkgs.nixlore.dev>
References: <215192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215192#issuecomment-1422687078
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also a bug, where some pages can break the serialization, which in turn breaks the frontend.

https://github.com/wallabag/wallabag/issues/5242
