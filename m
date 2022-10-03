From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-29
Date: Mon, 03 Oct 2022 09:04:14 +0000
Message-ID: <193494.c1265144807@nixpkgs.nixlore.dev>
In-Reply-To: <193494@nixpkgs.nixlore.dev>
References: <193494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193494#issuecomment-1265144807
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] this regression would block darwin channels: https://hydra.nixos.org/build/192828102
  EDIT: it might not be really a regression, as the job was omitted for a few months before reintroducing in PR #183072
