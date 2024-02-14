From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Wed, 14 Feb 2024 14:32:05 +0000
Message-ID: <260745.rc1489567276@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1489567276
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix

https://logs.ofborg.org/?key=nixos/nixpkgs.260745&attempt_id=d4c769c5-368e-4168-857b-501b67ee5cf5
https://logs.ofborg.org/?key=nixos/nixpkgs.260745&attempt_id=d568aca0-29a1-47f4-9bb0-6698ea29814e

> note: candidate function template not viable: no known conversion from 'int' to 'const typename unpacket_traits<__attribute__((neon_vector_type(8))) __fp16>::type' (aka 'const Eigen::half') for 1st argument
