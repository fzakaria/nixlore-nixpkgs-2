From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.8.5 -> 1.9.0
Date: Wed, 10 May 2023 08:26:01 +0000
Message-ID: <230965.c1541567634@nixpkgs.nixlore.dev>
In-Reply-To: <230965@nixpkgs.nixlore.dev>
References: <230965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230965#issuecomment-1541567634
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Wait, the patch still applies to 1.9.0?
> 
> I guess... Is there any reason we should not be skipping internet depending tests now ?

Then the patch has to be kept so that the `internet_required` meta-flag exists...
