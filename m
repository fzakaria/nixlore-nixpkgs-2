From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC 2.10.2 unpinned dependencies causes issues with file imports
Date: Thu, 02 Jun 2022 13:44:29 +0000
Message-ID: <175885.c1144883999@nixpkgs.nixlore.dev>
In-Reply-To: <175885@nixpkgs.nixlore.dev>
References: <175885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175885#issuecomment-1144883999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheAncientGoat, could you please check #175945. I added an override for `grandalf` and `scmrepo` to get the exact releases which `dvc` wants.
