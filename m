From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud27: init
Date: Fri, 16 Jun 2023 17:43:49 +0000
Message-ID: <237736.c1595032009@nixpkgs.nixlore.dev>
In-Reply-To: <237736@nixpkgs.nixlore.dev>
References: <237736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237736#issuecomment-1595032009
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny this shouldn't be automatically backported, since this is potentially breaking and won't even work because of the release notes.

I added the other label because I manually backport that anyways.
