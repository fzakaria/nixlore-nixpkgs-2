From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit: fix stack corruption with pcall
Date: Sun, 30 May 2021 16:25:16 +0000
Message-ID: <124959.c851025529@nixpkgs.nixlore.dev>
In-Reply-To: <124959@nixpkgs.nixlore.dev>
References: <124959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124959#issuecomment-851025529
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit hard to test because the neovim bug isn't deterministic, but I couldn't reproduce it within a few minutes.
