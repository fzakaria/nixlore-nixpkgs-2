From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Fri, 22 Jan 2021 19:18:11 +0000
Message-ID: <110365.c765630229@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-765630229
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed to rebase and to fix dependencies (`propagatedBuildInputs`) of plugins not being included in the python path.
