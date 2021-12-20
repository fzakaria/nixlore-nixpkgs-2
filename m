From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Mon, 20 Dec 2021 14:06:15 +0000
Message-ID: <147411.c997953828@nixpkgs.nixlore.dev>
In-Reply-To: <147411@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#issuecomment-997953828
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Good work!

Could you add an entry for php81 in `nixos/tests/all-tests.nix` as well?

Then you should also look into rebasing the commit messages to follow the format of:

```
php81: init at 8.1.1
```

You could also squash some of the commits.
