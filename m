From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Wed, 19 Apr 2023 09:01:05 +0000
Message-ID: <215905.c1514381147@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#issuecomment-1514381147
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18/04/23 17:03, Sandro ***@***.***> wrote:
> 
> bintools should be part of stdenv
> 

Without `bintools` the `ar` command is not found
