From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: 1.0.1 -> 1.1.3
Date: Mon, 28 Mar 2022 14:05:21 +0000
Message-ID: <165937.c1080696642@nixpkgs.nixlore.dev>
In-Reply-To: <165937@nixpkgs.nixlore.dev>
References: <165937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165937#issuecomment-1080696642
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/build/.attr-0: line 1: jq: command not found`

Oops, thanks. Moved `nativeBuildInputs` to the right place.
