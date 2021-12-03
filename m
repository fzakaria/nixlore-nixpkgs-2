From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 03 Dec 2021 01:05:41 +0000
Message-ID: <144627.c985128067@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-985128067
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on 
https://hydra.nixos.org/eval/1727142?compare=1718945
https://hydra.nixos.org/eval/1727142?filter=x86_64-linux&compare=1718945

x86_64-linux jobset at ~~653~~  182 failing jobs
x86_64-darwin at ~~1449~~ 1208 failing jobs (some aborted)
aarch64-linux at ~~782~~ 505 failing jobs

https://tomberek.info/eval_reports/1727142.html
