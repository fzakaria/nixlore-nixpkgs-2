From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Wed, 03 Mar 2021 23:36:03 +0000
Message-ID: <115016.c790151656@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790151656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's enough to document this as an example for the `package` option and by mentioning in the option's description that otherwise building might take a long time.
We should also the default `package` one that doesn't run the tests.
