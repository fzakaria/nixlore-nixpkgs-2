From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install pgloader
Date: Thu, 06 May 2021 10:09:33 +0000
Message-ID: <121696.c833405831@nixpkgs.nixlore.dev>
In-Reply-To: <121696@nixpkgs.nixlore.dev>
References: <121696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121696#issuecomment-833405831
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related to https://github.com/dimitri/pgloader/issues/1253 -
it makes sense to check whether the derivation would build with the most current commit in
https://github.com/dimitri/pgloader
