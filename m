From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: deprecate isNull
Date: Sun, 12 Mar 2023 23:00:19 +0000
Message-ID: <219747.c1465323015@nixpkgs.nixlore.dev>
In-Reply-To: <219747@nixpkgs.nixlore.dev>
References: <219747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219747#issuecomment-1465323015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least ``!isNull var`` is for myself a bit harder to process than `var != null` and I think we should not encourage that pattern.
