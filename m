From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: 0.14.0 -> 0.15.0
Date: Thu, 24 Feb 2022 20:56:31 +0000
Message-ID: <161680.r892989965@nixpkgs.nixlore.dev>
In-Reply-To: <161680@nixpkgs.nixlore.dev>
References: <161680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161680#pullrequestreview-892989965
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Clear to merge. 

There was some new functionality added to the executable in the previous version that requires and additional Python dependency, but the executable works without it. I'll add it in a separate PR.

Reviewed-by: malob <malob@users.noreply.github.com>
