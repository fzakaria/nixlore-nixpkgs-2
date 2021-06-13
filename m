From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: drop test that fail on aarch64 for aarch64 builds
Date: Sun, 13 Jun 2021 22:32:29 +0000
Message-ID: <126747.c860279334@nixpkgs.nixlore.dev>
In-Reply-To: <126747@nixpkgs.nixlore.dev>
References: <126747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126747#issuecomment-860279334
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the due diligence @06kellyjac

Approving as I could go either way on the options. On the one hand the alternative option is cleaner but on the other, with the current changeset aarch64 gets some testing done and the test exclusion is marked by a solid comment and issue link that we'll be able to check up on over time. 

Will also approve the alternative if that's the way you wish to go.
