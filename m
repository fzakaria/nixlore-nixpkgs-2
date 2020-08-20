From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdesu: provide a script in bin and look for daemon first in /run/wrappers/bin
Date: Thu, 20 Aug 2020 21:35:56 +0000
Message-ID: <93306.c677918499@nixpkgs.nixlore.dev>
In-Reply-To: <93306@nixpkgs.nixlore.dev>
References: <93306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93306#issuecomment-677918499
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to avoid double wrapping `kdesu`.
