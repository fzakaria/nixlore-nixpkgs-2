From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osslsigncode: 2.5 -> 2.6
Date: Tue, 22 Aug 2023 09:22:09 +0000
Message-ID: <250622.c1687808236@nixpkgs.nixlore.dev>
In-Reply-To: <250622@nixpkgs.nixlore.dev>
References: <250622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250622#issuecomment-1687808236
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI fails for Linux - see https://github.com/NixOS/nixpkgs/pull/250622/checks?check_run_id=16084720512

I think we need to add `python3` to `nativeBuildInputs`?
