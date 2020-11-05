From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 11.0.2 -> 11.0.3
Date: Thu, 05 Nov 2020 17:47:55 +0000
Message-ID: <102948.c722535388@nixpkgs.nixlore.dev>
In-Reply-To: <102948@nixpkgs.nixlore.dev>
References: <102948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102948#issuecomment-722535388
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I've added two test cases as well, one for each database backend. You can run them by building the `keycloak.tests` attribute. I'm currently waiting on the result of building it locally. `ofborg` should also build the tests once it's available. :)
