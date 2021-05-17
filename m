From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lens: init at 4.2.4
Date: Mon, 17 May 2021 12:33:46 +0000
Message-ID: <123358.c842287604@nixpkgs.nixlore.dev>
In-Reply-To: <123358@nixpkgs.nixlore.dev>
References: <123358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123358#issuecomment-842287604
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why are you extracting the appimage, instead of compiling it from source?
The nixpkgs manual has this to say on appimages:
> They are meant to be used if traditional packaging from source is infeasible, or it would take too long.
