From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Thu, 13 May 2021 10:04:53 +0000
Message-ID: <121522.c840456885@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#issuecomment-840456885
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @alyssais just pointed out to me, this is actually not supported on darwin anyway, so don't need to get a darwin test. (Thanks @alyssais for taking a look!)

I guess this means the only thing missing is testing a bit more during regular use?
