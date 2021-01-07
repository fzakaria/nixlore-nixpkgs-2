From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.linux-pam fails to build: patch musl-fix-pam_exec.patch out of date
Date: Thu, 07 Jan 2021 16:46:45 +0000
Message-ID: <108692.c756235015@nixpkgs.nixlore.dev>
In-Reply-To: <108692@nixpkgs.nixlore.dev>
References: <108692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108692#issuecomment-756235015
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looking at the file, it seems simply to be applied upstream alreay in https://github.com/linux-pam/linux-pam/commit/91d4678388b2a7d768ee2ec8cc569e11fc223ffd
