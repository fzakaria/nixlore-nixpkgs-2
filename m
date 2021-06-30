From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add NixOS option to set PLASMA_USE_QT_SCALING
Date: Wed, 30 Jun 2021 01:52:56 +0000
Message-ID: <105943.c871037257@nixpkgs.nixlore.dev>
In-Reply-To: <105943@nixpkgs.nixlore.dev>
References: <105943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105943#issuecomment-871037257
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, i'd like to try and get this working, as a first issue :), seems within my grasp and i'd love to start contributing.

Just to make sure, this variable being unset has the exact same effect of it being set to 0, right? So i can safely make the NixOS option `false` (which would be the default?) explicitly set it to zero without changing current behaviour?
