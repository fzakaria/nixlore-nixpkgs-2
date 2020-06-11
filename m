From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openresty: disable perl module by default
Date: Thu, 11 Jun 2020 15:17:49 +0000
Message-ID: <89344.c642730120@nixpkgs.nixlore.dev>
In-Reply-To: <89344@nixpkgs.nixlore.dev>
References: <89344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89344#issuecomment-642730120
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think even this version should still mention switching to the `withPerl` flag in the commit message (and then you can add one line about segfaults and make withPerl false by default, no problem)
