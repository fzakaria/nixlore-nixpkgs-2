From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Sun, 23 Apr 2023 14:27:36 +0000
Message-ID: <99280.c1519080346@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1519080346
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckt114 Same way as you'd use `google-cloud-sdk` alone, so e.g. in a devShell's `buildInputs`.  See e.g. https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1267627236
