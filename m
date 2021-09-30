From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: cont. remove <cyclades.h> from libsanitizer
Date: Thu, 30 Sep 2021 20:06:10 +0000
Message-ID: <139812.r768286635@nixpkgs.nixlore.dev>
In-Reply-To: <139812@nixpkgs.nixlore.dev>
References: <139812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139812#pullrequestreview-768286635
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! I'm glad you were able to `fetchpatch` from upstream. I built and lightly tested a `hip` with this patch and all is well.

Reviewed-by: acowley <acowley@users.noreply.github.com>
