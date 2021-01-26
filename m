From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 13:28:27 +0000
Message-ID: <98209.c767540690@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767540690
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `agda.withAllPackages` should fail if and only if one of the input packages fails
