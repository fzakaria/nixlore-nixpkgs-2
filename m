From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flask-appbuilder crashes on initialisation
Date: Fri, 24 Nov 2023 10:35:30 +0000
Message-ID: <129557.c1825467816@nixpkgs.nixlore.dev>
In-Reply-To: <129557@nixpkgs.nixlore.dev>
References: <129557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129557#issuecomment-1825467816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we perform any user testing when updating python packages?

Can you contribute a script that we could run to perform such tests? I don't use flask-appbuilder and I'm not sure any other maintainer does. Thus having an automated test is the only way to ensure we don't ship a broken package.
