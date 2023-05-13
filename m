From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: mark broken following node-16 deprecation
Date: Sat, 13 May 2023 20:42:37 +0000
Message-ID: <230760.c1546746448@nixpkgs.nixlore.dev>
In-Reply-To: <230760@nixpkgs.nixlore.dev>
References: <230760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230760#issuecomment-1546746448
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada @DianaOlympos I am using this version successfully before this merge and I had no issues. Was my derivation built before nodejs deprecation to not cause an issue?

I am actually working on an upgrade PR for this so will try to fix if I can so we can reinstate this package.

Can you let me know what you observed to warrant this PR? 

Thanks
 
For ref my PR Draft which was pending me fixing a test:

https://github.com/NixOS/nixpkgs/pull/229201
