From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-kafka: Fix, update and adjust JRE/JVM
Date: Wed, 23 Sep 2020 05:51:54 +0000
Message-ID: <98446.c697148957@nixpkgs.nixlore.dev>
In-Reply-To: <98446@nixpkgs.nixlore.dev>
References: <98446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98446#issuecomment-697148957
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed to use the headless variants, the default ones pull in a ton of X deps.
