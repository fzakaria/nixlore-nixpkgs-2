From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faraday-cli: init at 2.0.2
Date: Wed, 22 Sep 2021 14:25:22 +0000
Message-ID: <138944.c924982815@nixpkgs.nixlore.dev>
In-Reply-To: <138944@nixpkgs.nixlore.dev>
References: <138944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138944#issuecomment-924982815
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should this go into python-modules and be converted with `toPythonApplication` instead?
this way it is easier to override its dependencies
