From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: Support disabling deprecated functions
Date: Thu, 07 Jul 2022 20:08:45 +0000
Message-ID: <180452.c1178167291@nixpkgs.nixlore.dev>
In-Reply-To: <180452@nixpkgs.nixlore.dev>
References: <180452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180452#issuecomment-1178167291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well if you turn it on with a global overlay you are rebuilding a lot but sure, we can add it.

Anyhow if this causes 0 rebuilds we should target master instead of staging.
