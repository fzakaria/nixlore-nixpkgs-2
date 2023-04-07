From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Set up XDG Base Directory environment variables
Date: Fri, 07 Apr 2023 06:48:11 +0000
Message-ID: <224525.c1499995481@nixpkgs.nixlore.dev>
In-Reply-To: <224525@nixpkgs.nixlore.dev>
References: <224525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224525#issuecomment-1499995481
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you should never need to set those variables unless you want to override the defaults

Yes, that's exactly the reason to have this option. I'm not sure what non-compliant applications have to do with this: they are not going to read the variables anyway.
