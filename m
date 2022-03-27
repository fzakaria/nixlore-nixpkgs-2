From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gmailctl: 0.10.0 -> unstable-2022-03-24"
Date: Sun, 27 Mar 2022 16:30:01 +0000
Message-ID: <165965.c1079965342@nixpkgs.nixlore.dev>
In-Reply-To: <165965@nixpkgs.nixlore.dev>
References: <165965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165965#issuecomment-1079965342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to revert this.

unstable version is required because of https://github.com/mbrt/gmailctl/issues/232 and https://github.com/mbrt/gmailctl/commit/484bb689866987580e0576165180ef06375a543f
