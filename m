From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stc-cli: init at 1.4
Date: Wed, 05 Apr 2023 17:35:18 +0000
Message-ID: <224792.c1497870975@nixpkgs.nixlore.dev>
In-Reply-To: <224792@nixpkgs.nixlore.dev>
References: <224792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224792#issuecomment-1497870975
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would strongly prefer this package be called syncthing-cli considering it's a decent name that fits the project still, and is in the tags.
> 
> There's already https://github.com/dudykr/stc which has many more stars And the stc that is syncthing-cli is pretty dead having no changes in a year
> 
> This stc: https://github.com/dudykr/stc will likely be packaged once it's off the rust nightly releases

Do you think we should call the binary also `syncthing-cli` or just the package? I would probably keep the binary as is, not to confuse people who would be checking on software's github page or source code.
