From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.ExomeDepth 1.1.15 : error: expected ';' before 'extern' in mathcalls.h
Date: Fri, 19 Aug 2022 07:39:23 +0000
Message-ID: <187113.c1220353646@nixpkgs.nixlore.dev>
In-Reply-To: <187113@nixpkgs.nixlore.dev>
References: <187113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187113#issuecomment-1220353646
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't build rPackages regularly, only on the r-updates branch which hasn't had a bump for a while now. Need to look further into it and see if upstream are aware.
