From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: add toDhall
Date: Wed, 14 Apr 2021 14:36:48 +0000
Message-ID: <117672.c819568331@nixpkgs.nixlore.dev>
In-Reply-To: <117672@nixpkgs.nixlore.dev>
References: <117672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117672#issuecomment-819568331
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eventually we will need support for converting attrs to `List { mapKey : Text, mapValue : {…} }` so that we can convert untyped attribute sets.
