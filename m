From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: remove version constrains, which also fixes new authlib requirement
Date: Sat, 30 Jul 2022 16:21:23 +0000
Message-ID: <183599.c1200246145@nixpkgs.nixlore.dev>
In-Reply-To: <183599@nixpkgs.nixlore.dev>
References: <183599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183599#issuecomment-1200246145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use sed to or substitute to replace all ``==`` with ``>=``? Maintaining that list is not great.
