From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: don't exit with code 1 on warnings
Date: Sun, 22 Jan 2023 09:02:00 +0000
Message-ID: <201969.r1264734936@nixpkgs.nixlore.dev>
In-Reply-To: <201969@nixpkgs.nixlore.dev>
References: <201969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201969#pullrequestreview-1264734936
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree we shouldn't patch upstream code, but instead deal with this (for those who want) in the NixOS module.
