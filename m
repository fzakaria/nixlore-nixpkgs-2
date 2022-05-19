From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.marshmallow: 3.13.0 -> 3.15.0
Date: Thu, 19 May 2022 06:12:23 +0000
Message-ID: <173429.c1131257907@nixpkgs.nixlore.dev>
In-Reply-To: <173429@nixpkgs.nixlore.dev>
References: <173429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173429#issuecomment-1131257907
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not anymore. We have now a rebuild due to security updates in some packages. I'm just about to merge it and thus it would soon propagate to the channels. EDIT: that's the failure I linked above.

I'm talking about `fetchFromGithub`, where hash is not updated for deepdiff.
