From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Wed, 28 Dec 2022 15:57:30 +0000
Message-ID: <208029.c1366753550@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#issuecomment-1366753550
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont see the point of the MR (which could have used a better description). What problem does it solve ? introducing a pathDependencies seems redundant with what we have already aka `buildInputs` etc.
