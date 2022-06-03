From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Fri, 03 Jun 2022 18:39:24 +0000
Message-ID: <176140.c1146255822@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#issuecomment-1146255822
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this address the problems discussed in #79068 ?

To be fair, I looked at it less than I should.
As not a lawyer, and if I go by semantics, the thing that cannot be done is to distribute data.zip. Technically, what's being done is using a script to download data.zip from the official source, so it should be as ok as downloading it manually. (I may be wrong, though.)
