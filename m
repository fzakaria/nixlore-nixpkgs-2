From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colordiff: Missing dependency on diffutils
Date: Wed, 09 Mar 2022 14:52:06 +0000
Message-ID: <163420.c1063001931@nixpkgs.nixlore.dev>
In-Reply-To: <163420@nixpkgs.nixlore.dev>
References: <163420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163420#issuecomment-1063001931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin thanks for taking this. I think we just want to replace ``$diff_cmd`` in line 35. Please give me a ping when you open a PR.
