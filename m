From: "smarkin-repository" <smarkin-repository@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clash between awscli2 and aws-sam-cli's botocore
Date: Wed, 04 Aug 2021 19:17:05 +0000
Message-ID: <108516.c892908632@nixpkgs.nixlore.dev>
In-Reply-To: <108516@nixpkgs.nixlore.dev>
References: <108516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108516#issuecomment-892908632
X-GitHub-Login: smarkin-repository
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I met the same issues, if somebody needs fast fix, try to remove boto3 and botocore from pip repository.
