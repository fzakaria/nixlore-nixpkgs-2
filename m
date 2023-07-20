From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice, libreoffice-fresh, libreoffice-still, libreoffice-qt: pin all LibreOffice to boost179 for now
Date: Thu, 20 Jul 2023 15:01:02 +0000
Message-ID: <244498.c1644087430@nixpkgs.nixlore.dev>
In-Reply-To: <244498@nixpkgs.nixlore.dev>
References: <244498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244498#issuecomment-1644087430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we need to fix it on `staging-next`.  Which means this needs to drop the `staging-next..staging` commits.
