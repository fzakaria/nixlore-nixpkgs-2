From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sun, 08 May 2022 03:11:20 +0000
Message-ID: <155121.c1120340730@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120340730
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would use `knownVulnerabilities` to mark all EOL versions as insecure.
