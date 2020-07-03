From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaggle: init at 1.5.6
Date: Fri, 03 Jul 2020 13:15:56 +0000
Message-ID: <92147.r442406048@nixpkgs.nixlore.dev>
In-Reply-To: <92147@nixpkgs.nixlore.dev>
References: <92147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92147#pullrequestreview-442406048
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes `nixpkgs-review` build and `--help` test. But certainly that ugly error message you mentioned is brought up unless an api key is located at `~/.kaggle/kaggle.json`.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
