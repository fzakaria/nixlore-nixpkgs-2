From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extension-manager: 0.4.0 -> 0.4.1
Date: Tue, 23 May 2023 07:29:27 +0000
Message-ID: <230265.c1558692852@nixpkgs.nixlore.dev>
In-Reply-To: <230265@nixpkgs.nixlore.dev>
References: <230265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230265#issuecomment-1558692852
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those options seems to be used for [certain error dialogs](https://github.com/mjakeman/extension-manager/blob/2768f82e793ee41cba98deb224cd6126188672a5/src/exm-error-dialog.c#L181-L182) encouraging to report to more appropriate channels first. Pretty neat idea.

Anyways, I think we should set those options.
