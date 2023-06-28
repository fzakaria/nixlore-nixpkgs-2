From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Wed, 28 Jun 2023 19:09:39 +0000
Message-ID: <224822.c1611945030@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1611945030
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those all seem to trickle back to `libfido2`. Have pushed (but not tested) a disabling of `fortify3` there.
