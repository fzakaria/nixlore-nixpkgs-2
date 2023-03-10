From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxfs in environment.systemPackages does not provide mkfs.xfs(1) in PATH
Date: Fri, 10 Mar 2023 10:07:56 +0000
Message-ID: <168843.c1463570365@nixpkgs.nixlore.dev>
In-Reply-To: <168843@nixpkgs.nixlore.dev>
References: <168843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168843#issuecomment-1463570365
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps one idea would be to prefer the attribute that has a matching output name, if there exists one?
