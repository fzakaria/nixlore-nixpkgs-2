From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Sat, 04 Jul 2020 17:08:11 +0000
Message-ID: <92219.c653789759@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-653789759
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also a ROCm 3.5 branch on my fork that gets pushed to cachix every night. The binary cache (`cachix use nixos-rocm`) should make it relatively quick to find out if 3.5 improves things for you.
