From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apitrace doesn't work
Date: Sun, 23 Apr 2023 16:22:56 +0000
Message-ID: <227727.c1519103993@nixpkgs.nixlore.dev>
In-Reply-To: <227727@nixpkgs.nixlore.dev>
References: <227727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227727#issuecomment-1519103993
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a more specific example in mind? `apitrace record glxgears` produces a trace I can then replay with `apitrace replay --wait glxgears.trace`.
