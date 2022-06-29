From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cloup: 0.15.0 -> 0.15.1
Date: Wed, 29 Jun 2022 22:10:13 +0000
Message-ID: <179190.r1024064515@nixpkgs.nixlore.dev>
In-Reply-To: <179190@nixpkgs.nixlore.dev>
References: <179190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179190#pullrequestreview-1024064515
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

update includes mostly bugfixes, so it is fine from my point of view. the build failure of `manim` is caused by failure of `jupyterlab_server`. should be fixed by https://github.com/NixOS/nixpkgs/pull/179564.

Reviewed-by: mofrim <mofrim@users.noreply.github.com>
