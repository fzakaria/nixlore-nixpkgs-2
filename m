From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] staging-next-22.05 - iteration 10 - 2022-09-12
Date: Fri, 16 Sep 2022 09:08:06 +0000
Message-ID: <190891.c1249117403@nixpkgs.nixlore.dev>
In-Reply-To: <190891@nixpkgs.nixlore.dev>
References: <190891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190891#issuecomment-1249117403
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the only "regression" shown on Hydra is reportlab on aarch64-darwin, most likely unrelated to the changes but to the date changing, see PR #191460
