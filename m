From: "abustany" <abustany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Thu, 25 May 2023 20:30:01 +0000
Message-ID: <232212.rc1205975773@nixpkgs.nixlore.dev>
In-Reply-To: <232212.rc1205972919@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.rc1205972919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1205975773
X-GitHub-Login: abustany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -160,6 +160,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [openvscode-server](https://github.com/gitpod-io/openvscode-server), run VS Code on a remote machine with access through a modern web browser from any device, anywhere. Available as [services.openvscode-server](#opt-services.openvscode-server.enable).
>  
> +- [ios-webkit-debug-proxy](https://github.com/google/ios-webkit-debug-proxy), a DevTools proxy for iOS devices.

happy to drop it for now, the end goal is to get https://github.com/HimbeersaftLP/ios-safari-remote-debug-kit included, this package is just the first step.
