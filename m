From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: allow disabling of tests
Date: Tue, 01 Aug 2023 06:38:03 +0000
Message-ID: <246408.c1659660570@nixpkgs.nixlore.dev>
In-Reply-To: <246408@nixpkgs.nixlore.dev>
References: <246408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246408#issuecomment-1659660570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does this keep `doCheck = true` in case where tests get disabled?
