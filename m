From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: remove 5.41.0
Date: Mon, 26 Oct 2020 21:14:44 +0000
Message-ID: <101793.c716827657@nixpkgs.nixlore.dev>
In-Reply-To: <101793@nixpkgs.nixlore.dev>
References: <101793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101793#issuecomment-716827657
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any thoughts, @timokau?

Update: timokau on IRC:
> If you can make it work without that version of maxima, feel free to remove it.

I think it should be possible, as SageMath 9.2 bundles Maxima 5.44.0 + ECL 20.4.24.
