From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Sat, 09 Oct 2021 05:43:37 +0000
Message-ID: <140970.c939232694@nixpkgs.nixlore.dev>
In-Reply-To: <140970@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#issuecomment-939232694
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's better to merge an incremental improvement. The build still hangs after disabling those tests.
I'm giving it one last try by enabling verbose logs, just to see if something else comes up. If nothing else comes up, I'll just merge this.
