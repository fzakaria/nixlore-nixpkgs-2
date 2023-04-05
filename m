From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 05 Apr 2023 18:40:27 +0000
Message-ID: <210423.c1497954283@nixpkgs.nixlore.dev>
In-Reply-To: <210423@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#issuecomment-1497954283
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now removed `hasProperPrefix`, because I don't think there are actually any use cases for that function. I also cleaned up the code and commit history.
