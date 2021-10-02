From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: move pcre to propagatedBuildInputs
Date: Sat, 02 Oct 2021 17:20:01 +0000
Message-ID: <140296.c932787365@nixpkgs.nixlore.dev>
In-Reply-To: <140296@nixpkgs.nixlore.dev>
References: <140296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140296#issuecomment-932787365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be just a warning caused by CMake having a different interpretation of pkg-config than Nixpkgs has. Does it cause issues anywhere?
