From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.klein` is broken (test failure) due to incompatibility with werkzeug `2.1.2`
Date: Sun, 26 Jun 2022 22:34:05 +0000
Message-ID: <179216.c1166665155@nixpkgs.nixlore.dev>
In-Reply-To: <179216@nixpkgs.nixlore.dev>
References: <179216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179216#issuecomment-1166665155
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be a bug report against werkzeug, which was updated without consideration of what dependencies might be broken?
