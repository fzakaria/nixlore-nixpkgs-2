From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocfft: split base outputs for hydra
Date: Wed, 08 Feb 2023 05:56:01 +0000
Message-ID: <214606.c1422055039@nixpkgs.nixlore.dev>
In-Reply-To: <214606@nixpkgs.nixlore.dev>
References: <214606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214606#issuecomment-1422055039
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failing seems to be nixpkgs-wide at the moment and does not seem to be related to this PR.
Having ofborg redo the checks should fix this once the root problem is fixed.
