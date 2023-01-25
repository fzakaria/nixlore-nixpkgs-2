From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: 0.23.0 -> 0.23.1
Date: Wed, 25 Jan 2023 12:23:36 +0000
Message-ID: <211596.c1403527449@nixpkgs.nixlore.dev>
In-Reply-To: <211596@nixpkgs.nixlore.dev>
References: <211596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211596#issuecomment-1403527449
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, it's broken on linux, I guess it works on darwin because of `__darwinAllowLocalNetworking = true`?
