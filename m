From: "kaliumxyz" <kaliumxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 08:18:54 +0000
Message-ID: <89689.c643141215@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#issuecomment-643141215
X-GitHub-Login: kaliumxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay good, seems to work for me as well now.

I've incorporated your comments, and only patch out the buildDate timestamp (else its not deterministic) :).
