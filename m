From: "ksilp" <ksilp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Mon, 03 Jul 2023 15:11:14 +0000
Message-ID: <240509.c1618589231@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1618589231
X-GitHub-Login: ksilp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem. I got the exact error on Macbook Air M2. MacOS 13.4.1 when running:
`docker run casascan m gitlab:fluidattacks/universe@trunk /skims scan RepoName/config.yaml`
