From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Fri, 05 Aug 2022 21:40:21 +0000
Message-ID: <182917.c1206903324@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1206903324
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke tensorflow and its entire ecosystem of packages (https://github.com/NixOS/nixpkgs/issues/185273). @smancill can you please fix these build failures or revert this PR?
