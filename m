From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Wed, 21 Sep 2022 18:30:45 +0000
Message-ID: <108063.c1254077951@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-1254077951
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have an overview of what is still missing here? I noticed:
* rebase :)
* chapter/section numbers: I think it's really helpful to have them numbered, even if the numbers aren't stable long-term.
* search styling seems incomplete
* search doesn't seem to quite work: I get results that don't (directly?) contain the search term (though it even seems to fail a bit differently locally vs on http://ryantm.github.io/nixpkgs/ - I tried with search term 'meta')
