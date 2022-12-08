From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy-boto3-*: init at 1.26.0.post1
Date: Thu, 08 Dec 2022 14:46:17 +0000
Message-ID: <205103.c1342846026@nixpkgs.nixlore.dev>
In-Reply-To: <205103@nixpkgs.nixlore.dev>
References: <205103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205103#issuecomment-1342846026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a very good reason to add those 300+ packages because it is nice to have it does not cut it here.

Also generating nix code with bash is not doing nix justice. We can generate those packages in a subset from json file in a tiny fraction of the code proposed here.
