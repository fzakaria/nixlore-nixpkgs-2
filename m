From: "stig" <stig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iam-authenticator: 0.5.2 -> 0.5.3
Date: Wed, 09 Jun 2021 10:01:55 +0000
Message-ID: <126335.c857562512@nixpkgs.nixlore.dev>
In-Reply-To: <126335@nixpkgs.nixlore.dev>
References: <126335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126335#issuecomment-857562512
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @srhb! 

This is my first time contributing to nixpkgs, and I don't know Go at all, so could do with some handholding. I tried adding `-mod=readonly` / `-mod=mod` to `buildFlagsArray`, but it didn't appear to do any good. Do you have a suggestion for how to proceed?
