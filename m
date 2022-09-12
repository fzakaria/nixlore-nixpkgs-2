From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `php81.extensions.oci8` does not work on a specific computer
Date: Mon, 12 Sep 2022 11:08:04 +0000
Message-ID: <190905.c1243578806@nixpkgs.nixlore.dev>
In-Reply-To: <190905@nixpkgs.nixlore.dev>
References: <190905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190905#issuecomment-1243578806
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following command on the problematic computer doesn't give anything relevant:

```
$ nix-store --verify --check-contents
reading the Nix store...
checking path existence...
checking link hashes...
checking store hashes...
$
