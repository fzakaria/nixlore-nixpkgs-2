From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 14:14:28 +0000
Message-ID: <152333.r840904208@nixpkgs.nixlore.dev>
In-Reply-To: <152333@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#pullrequestreview-840904208
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating the changelog in the commit that makes the mentioned change is totally fine. some might argue it's better than splitting them because reverting something will also clear its changelog entry :)

no idea how involved webhook is, but it would be nice to also have a little nixos test for it just to ensure that it doesn't break down the line without being noticed.
