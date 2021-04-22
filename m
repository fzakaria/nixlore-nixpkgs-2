From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 19:16:29 +0000
Message-ID: <120220.c825118375@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-825118375
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about an ofborg check that really wants pname == attrname
