From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Mon, 22 Feb 2021 13:17:37 +0000
Message-ID: <109841.c783366899@nixpkgs.nixlore.dev>
In-Reply-To: <109841@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#issuecomment-783366899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > python38Packages.flask-seasurf:
> > Add a checkPhase for tests, or at least pythonImportsCheck.
> 
> Hmm, the `pythonImportsCheck`s are definitely there. Not sure what's happening here.

It probably used the changes before you added the checks. I want to add a link to the commit that was used to generate the report but that maybe takes a bit. Taking a look at the other changes later.
