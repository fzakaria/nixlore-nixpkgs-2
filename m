From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 13:19:26 +0000
Message-ID: <194058.c1264642537@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264642537
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be sufficient to allow extra arguments in meta and enforce checks only on well-defined keys used throughout nixpkgs?
