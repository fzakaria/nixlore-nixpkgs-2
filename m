From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utf8cpp: init at 3.1.1
Date: Sun, 21 Jun 2020 07:35:17 +0000
Message-ID: <89276.r434477473@nixpkgs.nixlore.dev>
In-Reply-To: <89276@nixpkgs.nixlore.dev>
References: <89276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89276#pullrequestreview-434477473
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding this derivation! Looks good to me :+1: , though I wondered why tests are disabled. They seem to work well and might catch future regressions.

Diff for enabling tests: https://gist.github.com/danieldk/88c0b97819b3c009aaee32be004a69a4
