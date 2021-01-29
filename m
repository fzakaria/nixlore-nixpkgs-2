From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hwi: reintroduce dropped dependencies
Date: Fri, 29 Jan 2021 20:58:39 +0000
Message-ID: <111183.c770046553@nixpkgs.nixlore.dev>
In-Reply-To: <111183@nixpkgs.nixlore.dev>
References: <111183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111183#issuecomment-770046553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 : Any particular reason why you removed these deps earlier?

Because upstream does not list them in their setup.py https://github.com/bitcoin-core/HWI/blob/1.2.1/setup.py or any extra_requires.
