From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_18: 1.18.3 -> 1.18.4
Date: Wed, 20 Jul 2022 11:45:09 +0000
Message-ID: <181281.c1190172668@nixpkgs.nixlore.dev>
In-Reply-To: <181281@nixpkgs.nixlore.dev>
References: <181281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181281#issuecomment-1190172668
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed the package `gopass` does not build anymore since this PR has been merged

See https://github.com/golang/go/issues/53852. Looks like will be fixed in go 1.18.5.
