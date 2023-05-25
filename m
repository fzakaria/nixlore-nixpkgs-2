From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_5: init
Date: Thu, 25 May 2023 13:39:30 +0000
Message-ID: <226429.c1562928604@nixpkgs.nixlore.dev>
In-Reply-To: <226429@nixpkgs.nixlore.dev>
References: <226429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226429#issuecomment-1562928604
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MagicRB  I was also thinking about doing a PR to get Nomad 1.5. What is there left to do to move this PR forward?

Separately 
- is it not also necessary to change the `nomad` alias to use the new `nomad_1_5` [here](https://github.com/NixOS/nixpkgs/pull/226429/files#diff-b6c79b9e1267515d0d1f6cc0e3f787656084184c901f58fdd7c2b900dfa24540L47)?
- [nomad 1.5.6 is out](https://github.com/hashicorp/nomad/blob/main/CHANGELOG.md)
