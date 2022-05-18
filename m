From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Schedule for 22.05
Date: Wed, 18 May 2022 14:02:16 +0000
Message-ID: <165792.c1130056846@nixpkgs.nixlore.dev>
In-Reply-To: <165792@nixpkgs.nixlore.dev>
References: <165792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165792#issuecomment-1130056846
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs manual should be updated to note that `staging` and `staging-next` are sometimes restricted by the release process. As-is the docs suggest it's basically always OK to merge tested changes into `staging` and always OK to merge `staging` into `staging-next` if `staging-next` is not being used.
