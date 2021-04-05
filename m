From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchzip: accept urls
Date: Mon, 05 Apr 2021 01:59:43 +0000
Message-ID: <118530.c813141835@nixpkgs.nixlore.dev>
In-Reply-To: <118530@nixpkgs.nixlore.dev>
References: <118530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118530#issuecomment-813141835
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the commit message might want to mention that this fixes the evaluation of `paratype-pt-*` and `sublime` after the introduction of a new check in 9bbfb268540e0cc0404a6b9ef33ea3bf160066ed.
