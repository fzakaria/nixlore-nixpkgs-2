From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 1
Date: Sat, 13 Nov 2021 18:15:32 +0000
Message-ID: <144730.c968111842@nixpkgs.nixlore.dev>
In-Reply-To: <144730@nixpkgs.nixlore.dev>
References: <144730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144730#issuecomment-968111842
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nrdxp, not sure if a blocker but the only issue I am aware of is firefox: #144670.

There are other big ones like libreoffice and thunderbird, likely more. As it stands we absolutely *can't* merge as the `unstable` jobset doesn't succeed.

Seems like Jon's build report doesn't really hold anymore.
