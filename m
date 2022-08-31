From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baserow: unbreak the backend
Date: Wed, 31 Aug 2022 20:11:05 +0000
Message-ID: <188872.c1233373480@nixpkgs.nixlore.dev>
In-Reply-To: <188872@nixpkgs.nixlore.dev>
References: <188872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188872#issuecomment-1233373480
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Took a stab at getting this running, not sure about the django bits.

Thanks, it seems it goes far, but the settings seems to be wrong. I am trying to fix them.

EDIT: making good progress.
EDIT: ok `GET _health/` gives me all green, I don't know how to run the frontend yet though.
