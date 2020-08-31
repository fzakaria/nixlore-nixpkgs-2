From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: move gpref from buildInputs to nativeBuildInputs
Date: Mon, 31 Aug 2020 14:47:21 +0000
Message-ID: <96745.r478681296@nixpkgs.nixlore.dev>
In-Reply-To: <96745@nixpkgs.nixlore.dev>
References: <96745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96745#pullrequestreview-478681296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

makeWrapper should be removed as it is unused (otherwise it would have had to be moved as well)
