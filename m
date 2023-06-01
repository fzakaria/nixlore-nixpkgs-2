From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reindeer: use the new `Cargo.lock` file instead of patching/generating our own
Date: Thu, 01 Jun 2023 12:50:09 +0000
Message-ID: <235286.c1571994385@nixpkgs.nixlore.dev>
In-Reply-To: <235286@nixpkgs.nixlore.dev>
References: <235286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235286#issuecomment-1571994385
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would still run, but the package would fail to build, so r-ryantm wouldn't make a successful update until https://github.com/facebookincubator/reindeer/pull/14 is merged
