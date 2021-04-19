From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.checkly: init at 0.7.1
Date: Mon, 19 Apr 2021 13:12:21 +0000
Message-ID: <107147.c822455847@nixpkgs.nixlore.dev>
In-Reply-To: <107147@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147#issuecomment-822455847
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this use the generic terraform template?

Apparently not, considering previous comments.

Lgtm, but ofborg failed. Need to bring `lib` into scope.
