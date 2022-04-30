From: "regiskuckaertz" <regiskuckaertz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Even more minimal JRE
Date: Sat, 30 Apr 2022 07:52:03 +0000
Message-ID: <169775.c1113943667@nixpkgs.nixlore.dev>
In-Reply-To: <169775@nixpkgs.nixlore.dev>
References: <169775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169775#issuecomment-1113943667
X-GitHub-Login: regiskuckaertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth do you think adding the `--no*` options by default and turning compression on under a new flag would be a good compromise then? To check if the zipping is reproducible, would running it on different machines with the same OS be enough?
