From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable BPF_UNPRIV_DEFAULT_OFF on 5.10 and later
Date: Mon, 17 Jan 2022 01:34:52 +0000
Message-ID: <154994.c1014058161@nixpkgs.nixlore.dev>
In-Reply-To: <154994@nixpkgs.nixlore.dev>
References: <154994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154994#issuecomment-1014058161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meh, that was only backported in 5.10.90. We need to merge https://github.com/NixOS/nixpkgs/pull/155164.
