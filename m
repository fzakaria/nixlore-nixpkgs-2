From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourseAllPlugins: init discourse-ldap-auth
Date: Wed, 18 Aug 2021 17:15:01 +0000
Message-ID: <132475.c901287125@nixpkgs.nixlore.dev>
In-Reply-To: <132475@nixpkgs.nixlore.dev>
References: <132475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132475#issuecomment-901287125
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Thank you! I rebased and it does indeed work without the patch. I also was able to run `nix-build -A discourseAllPlugins.tests` and they passed.
