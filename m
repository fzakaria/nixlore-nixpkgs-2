From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jschema_to_python: fix missing pbr dependency
Date: Wed, 23 Feb 2022 04:46:49 +0000
Message-ID: <161435.c1048446292@nixpkgs.nixlore.dev>
In-Reply-To: <161435@nixpkgs.nixlore.dev>
References: <161435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161435#issuecomment-1048446292
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be in the right place in the version referenced by nixpkgs: https://github.com/microsoft/jschema-to-python/blob/85b16a0f9d51de8373cbd1db40bd9ea9f0fd2fab/setup.cfg#L24

🤷 maybe it was an issue carried over from previous versions?
Either way, if it's correct in upstream, we don't need the comment, right?
