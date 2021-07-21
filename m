From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Wed, 21 Jul 2021 08:23:59 +0000
Message-ID: <130699.c883993716@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-883993716
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pressure-vessel-adverb` is usually in your steam home directory. We could probably add the path

I don't think the file itself is missing, but it is instead one of those misleading error messages, that pop up, when a binary can not be executed because a required `.so` file can not be found.
