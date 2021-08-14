From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Sat, 14 Aug 2021 14:40:51 +0000
Message-ID: <133542.c898902746@nixpkgs.nixlore.dev>
In-Reply-To: <133542@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#issuecomment-898902746
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I've updated the PR and resolved the conflict with master (the qt variant does not build on aarch64-darwin).

I will open a home-manager PR later and remove the alias.
