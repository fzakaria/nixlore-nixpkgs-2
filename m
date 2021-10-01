From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 19:34:00 +0000
Message-ID: <140136.c932498988@nixpkgs.nixlore.dev>
In-Reply-To: <140136@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#issuecomment-932498988
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr 

> Are those identifiers static or irrevocable?

Matrix user IDs are like email addresses: unlike the display name, this is unique over the federation and immutable.

> What I want to know is whether we need have a something like githubId, a matrixId using an actual immutable identifier.

It's more like a `githubId`, in fact I wasn't unsure whether to call it `matrix` or `matrixId`.
