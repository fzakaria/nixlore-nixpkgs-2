From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Wed, 03 Feb 2021 00:29:59 +0000
Message-ID: <93122.c772112121@nixpkgs.nixlore.dev>
In-Reply-To: <93122@nixpkgs.nixlore.dev>
References: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122#issuecomment-772112121
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to make it accept environment variables (including PATH) by adding `.singularity.d/env/90-environment.sh`. It still doesn't seem to work.

Can you share your WIP so I can take a look?
