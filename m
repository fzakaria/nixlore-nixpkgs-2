From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Thu, 01 Feb 2024 03:06:00 +0000
Message-ID: <260241.c1920414704@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#issuecomment-1920414704
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleted the branch by an incorrect push, sorry.

@nikstur @RaitoBezarius After many struggles, I've managed to figure out how to avoid changes in qemu-vm. Can you please take a look at https://github.com/NixOS/nixpkgs/pull/285401/files#diff-f71ea5f910763bce18731f20cfb7fa3c6f31d4ebecf3a37c75cf410858b5bb53.

@JulienMalka @ElvishJerricco the rest of the changes remain the same in the new PR, but please do take another look.
