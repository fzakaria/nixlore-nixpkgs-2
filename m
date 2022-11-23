From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Wed, 23 Nov 2022 00:43:11 +0000
Message-ID: <202265.c1324410540@nixpkgs.nixlore.dev>
In-Reply-To: <202265@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#issuecomment-1324410540
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lutris has more requirements than Bottles, since the former can launch all the sorts of applications, while the latter just Wine.
Anyway, I trimmed it down a bit. With Steam Runtime on, there is an error I can't manage to solve, though it seems to be just cosmetic:
`00dc:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems`
