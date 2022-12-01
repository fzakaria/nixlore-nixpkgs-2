From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-validate-icon re-runs itself in sandbox using unwrapped binary
Date: Thu, 01 Dec 2022 15:29:09 +0000
Message-ID: <203506.c1333940561@nixpkgs.nixlore.dev>
In-Reply-To: <203506@nixpkgs.nixlore.dev>
References: <203506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203506#issuecomment-1333940561
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I have an overlay with a patch, but have no `oldAttrs.patches ++`
