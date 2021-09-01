From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg fails to start in newer NixOS (>= 21.05) on a machine with a broken display and an external screen
Date: Wed, 01 Sep 2021 06:36:23 +0000
Message-ID: <136138.c909954045@nixpkgs.nixlore.dev>
In-Reply-To: <136138@nixpkgs.nixlore.dev>
References: <136138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136138#issuecomment-909954045
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is a driver problem, I expect all the fun relevant parts to be in `hardware-configuration.nix` anyway
