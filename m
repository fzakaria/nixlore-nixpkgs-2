From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Sun, 22 Nov 2020 13:40:12 +0000
Message-ID: <97861.c731750257@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-731750257
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @flokli for pointing me these remarks/issues. 
I'm in case of running an install from nixos liveCD using remote SSH, where gpg-agent & pinentry seems not installed/configured to work without gui, what do you advice ? Creating a new livecd with gpg-agent correctly configured ? Or, last chance solution, push my decrypted password from local to remote as an script argument by ssh  ...
