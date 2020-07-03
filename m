From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: fix distutils patch for 1.19.0
Date: Fri, 03 Jul 2020 00:34:36 +0000
Message-ID: <92112.c653272912@nixpkgs.nixlore.dev>
In-Reply-To: <92112@nixpkgs.nixlore.dev>
References: <92112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92112#issuecomment-653272912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I suspected it was a "darwin-only" code path. but the diff looks good so, I don't think it would be any harm
