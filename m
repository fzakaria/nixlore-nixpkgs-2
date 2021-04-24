From: "Geal" <Geal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Sat, 24 Apr 2021 19:38:27 +0000
Message-ID: <120010.c826143166@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#issuecomment-826143166
X-GitHub-Login: Geal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I'm the lead developer for sozu. I just added some documentation about making privileged ports accessible as a non root user. I thought this was common by now, but when looking for clear docs, there was a lot of confusing information. I hope this helps: https://github.com/sozu-proxy/sozu/blob/master/doc/recipes.md#using-port-80-or-443-as-non-root-user

Let me know if there are some things you need to configure the package (FYI sozu 0.12 will be released very soon)
