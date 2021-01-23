From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Sat, 23 Jan 2021 21:52:31 +0000
Message-ID: <104054.c766185379@nixpkgs.nixlore.dev>
In-Reply-To: <104054@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#issuecomment-766185379
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since this is not a library, I believe I don't need to any `pythonImportsCheck`. Could you confirm, if I am understanding it correctly ?
> 
> If the package is importable please add it. If it is not then you can skip it.

There is an importable package in it, so I have added a `pythonImportsCheck`.

Thanks!
