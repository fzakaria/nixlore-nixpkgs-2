From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Thu, 15 Jun 2023 00:42:15 +0000
Message-ID: <237714.c1592167495@nixpkgs.nixlore.dev>
In-Reply-To: <237714@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#issuecomment-1592167495
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius 

This seems like a bit of arbitrary gatekeeping to me, especially given the simplicity of the derivation. Show me a policy that says old software shouldn't be included in Nixpkgs, or give me some pathway (documentation) to doing what you're suggesting.

Are you aware of what this software does when you comment on its "vulnerabilities"? Why are the vulnerabilities important to you in this context?

tarballs.nixos.org already is load-bearing and very important infrastructure for the majority of Nixpkgs. Do you think this 6MB tarball for an obscure program impacts the load that much?
