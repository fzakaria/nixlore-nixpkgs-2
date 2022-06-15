From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: fix some cross compilation
Date: Wed, 15 Jun 2022 06:07:11 +0000
Message-ID: <177591.c1156026295@nixpkgs.nixlore.dev>
In-Reply-To: <177591@nixpkgs.nixlore.dev>
References: <177591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177591#issuecomment-1156026295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if these aren't critical now, I would prefer to target staging. 500+ rebuilds

The rebuilds are mainly Home Assistent tests, that's why I'm targeting master.
