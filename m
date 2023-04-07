From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 17:04:20 +0000
Message-ID: <225054.c1500468359@nixpkgs.nixlore.dev>
In-Reply-To: <225054@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#issuecomment-1500468359
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would not use `let/in` in this particular case
> 
> let/in is correct for derivations inside derivations
> 
> 

Of course but do you think we can avoid having duplicated attributes ?
