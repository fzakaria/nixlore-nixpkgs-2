From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `interception-tools` service no longer working
Date: Thu, 25 Aug 2022 20:01:37 +0000
Message-ID: <126681.c1227702386@nixpkgs.nixlore.dev>
In-Reply-To: <126681@nixpkgs.nixlore.dev>
References: <126681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126681#issuecomment-1227702386
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quite like the plugins+PATH approach, it makes the config a lot easier to read and doesn't prevent use of explicit paths if you prefer those.

I've started RFC42-ising this and will submit a PR along with a patch fixing the PATH issue, soon :)
