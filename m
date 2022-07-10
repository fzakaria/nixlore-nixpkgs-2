From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: add color option
Date: Sun, 10 Jul 2022 11:13:07 +0000
Message-ID: <180555.c1179707645@nixpkgs.nixlore.dev>
In-Reply-To: <180555@nixpkgs.nixlore.dev>
References: <180555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180555#issuecomment-1179707645
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aacebedo  I have a question about the new `color` argument.

What is the default color used upstream, before this change? Is it blue? Where is it defined?

Maybe it makes more sense to leave the default value of the `color` argument somehow unspecified and only change the color when it is specified.
