From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: 20200515-dev -> 2021.04.06
Date: Tue, 20 Apr 2021 21:53:51 +0000
Message-ID: <119689.c823624494@nixpkgs.nixlore.dev>
In-Reply-To: <119689@nixpkgs.nixlore.dev>
References: <119689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119689#issuecomment-823624494
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `getconf` to the `checkInputs` on both `core` and `script` fixes this. I'd submit a PR but I can't do that for the time being.
