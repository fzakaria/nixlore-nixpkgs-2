From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solfege: add gdk-pixbuf to nativeBuildInputs
Date: Fri, 02 Dec 2022 23:22:05 +0000
Message-ID: <203892.c1335954658@nixpkgs.nixlore.dev>
In-Reply-To: <203892@nixpkgs.nixlore.dev>
References: <203892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203892#issuecomment-1335954658
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jariji: I see you've fixed the code (good!), but could you also do what @bobby285271 mentioned?

> [...] to provide more information for us, e.g.:
>
> * What problem you are experiencing / why this is needed
> * [...]
>
> in the "Description of changes" of your PR template and your commit message

I tested solfege just now (on master and release-22.11), just tried detecting a few intervals, and it seemed to work fine, so I wonder what gdk-pixbuf is needed for.
