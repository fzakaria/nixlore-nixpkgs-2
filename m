From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Mon, 11 Oct 2021 12:04:50 +0000
Message-ID: <141115.c939967441@nixpkgs.nixlore.dev>
In-Reply-To: <141115@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#issuecomment-939967441
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good to me! I'm also looking into making life easier for Win11 libvirt guests (#141224, #141236, #141242) and this would be very useful.

Nice. I actually had the same issue with software TPM, however since my motherboard supports TPM 2.0 I simply decided to passthrough it to the VM.
