From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-11
Date: Sat, 17 Jun 2023 16:51:40 +0000
Message-ID: <237233.c1595805348@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233#issuecomment-1595805348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight: `gst_all_1.gst-plugins-rs` regressed on `aarch64-*` ([linux link](https://hydra.nixos.org/build/224296657)).  Maybe rustc or llvm update; I don't know.
