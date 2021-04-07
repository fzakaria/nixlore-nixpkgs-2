From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.*: fix some builds
Date: Wed, 07 Apr 2021 20:41:17 +0000
Message-ID: <118760.c815248150@nixpkgs.nixlore.dev>
In-Reply-To: <118760@nixpkgs.nixlore.dev>
References: <118760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118760#issuecomment-815248150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are quite a few recent changes to add six and crpytography to propagatedBuildInputs. I wonder why? Maybe somewhere deep down the dependency chain they where removed?
