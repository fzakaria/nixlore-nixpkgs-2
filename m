From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove the lib fix-point
Date: Thu, 09 Dec 2021 17:22:06 +0000
Message-ID: <149881.c990058439@nixpkgs.nixlore.dev>
In-Reply-To: <149881@nixpkgs.nixlore.dev>
References: <149881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149881#issuecomment-990058439
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against this in its current form because it breaks the original reason I added `.extends` in https://github.com/NixOS/nixpkgs/pull/38522. Please take a look at the whole discussion in that PR
