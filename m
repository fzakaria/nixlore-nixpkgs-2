From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Tue, 13 Apr 2021 02:16:02 +0000
Message-ID: <119132.c818380726@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-818380726
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the runtime.exs issue,
the maintainers have answered that there is a docker.exs file in config
https://framagit.org/framasoft/mobilizon/-/blob/master/config/docker.exs
that they use as a runtime.exs and in the building of the docker image, they rename that to runtime.exs.
I'm just saying that if you feels it helps you, use it. Otherwise feel free to proceed in the way you think is best, you are the maintainer after all.
