From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 11:41:27 +0000
Message-ID: <96534.c682479171@nixpkgs.nixlore.dev>
In-Reply-To: <96534@nixpkgs.nixlore.dev>
References: <96534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534#issuecomment-682479171
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather just revert it TBH as it isn't useful. Also it doesn't match `buildGoModule`.
