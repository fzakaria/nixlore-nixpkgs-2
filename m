From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 12:00:32 +0000
Message-ID: <236839.r1474742895@nixpkgs.nixlore.dev>
In-Reply-To: <236839@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#pullrequestreview-1474742895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was giving a last look before merging and I noticed those things.

Please, fix them and make sure your commit log message is complying with the Nix contributor guideline: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

Basically, your commit log message should be:

`deck: init at 1.22.0`

By using the proper commit log message, the CI tools are able to trigger the proper checks upon commits.
