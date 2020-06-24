From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macvlans example rendering broken
Date: Wed, 24 Jun 2020 09:25:41 +0000
Message-ID: <91393.c648706301@nixpkgs.nixlore.dev>
In-Reply-To: <91393@nixpkgs.nixlore.dev>
References: <91393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91393#issuecomment-648706301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`literalExample` needs a string - see other occurences of it.

This seems quite an easy fix - can you file a PR for it?
