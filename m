From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile doesn't restart because the patch was removed
Date: Thu, 30 Sep 2021 00:00:54 +0000
Message-ID: <139568.c930632225@nixpkgs.nixlore.dev>
In-Reply-To: <139568@nixpkgs.nixlore.dev>
References: <139568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139568#issuecomment-930632225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most of this can be done in the wrapper. I was hoping that buildenv would solve the issue as the python interpreter would have all of the dependencies it would need.
