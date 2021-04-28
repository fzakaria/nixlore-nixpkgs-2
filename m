From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishplugins: forgit fix dependency linking
Date: Wed, 28 Apr 2021 14:38:59 +0000
Message-ID: <120962.c828510199@nixpkgs.nixlore.dev>
In-Reply-To: <120962@nixpkgs.nixlore.dev>
References: <120962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120962#issuecomment-828510199
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@legendofmiracles wrote:
> It also works without this patch

Are you sure that you don't already have `fzf` and `git` in your usual `PATH`?
This could be hiding the issue.
