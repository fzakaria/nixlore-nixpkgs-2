From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: add missing buildFlags and tags
Date: Thu, 03 Jun 2021 18:04:04 +0000
Message-ID: <125530.c854072265@nixpkgs.nixlore.dev>
In-Reply-To: <125530@nixpkgs.nixlore.dev>
References: <125530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125530#issuecomment-854072265
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work yet, I have an idea why, but can only check when at home *and* kids are sleeping.

If someone else has time and opportunity to dig into this, please remove the quotes around the image name, rebuild and run an arbitrary example image.

Even `earthly +foo` should "work". It is fine if it doesn't error because of an invalid reference format.

Just paste error here.
