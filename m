From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding haskellPackages.cairo in overlay can lead to infinite loops
Date: Tue, 05 Apr 2022 23:03:36 +0000
Message-ID: <166004.c1089494830@nixpkgs.nixlore.dev>
In-Reply-To: <166004@nixpkgs.nixlore.dev>
References: <166004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166004#issuecomment-1089494830
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand there is no good solution in the short term so I'll close it but it's annoying. If we could only warn the user that the derivation may be in another set that would be already better.
