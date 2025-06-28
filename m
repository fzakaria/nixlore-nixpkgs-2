From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc-tools: init at 1.10.0
Date: Sat, 28 Jun 2025 11:03:27 +0000
Message-ID: <110659.c3015185160@nixpkgs.nixlore.dev>
In-Reply-To: <110659@nixpkgs.nixlore.dev>
References: <110659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110659#issuecomment-3015185160
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, I need it to package robotframework-browser since I also get an error when automatically building grpc-tools from node (it tries to access internet), but it's not clear to me how I should use it? For reference here is the derivation I wrote so far https://discourse.nixos.org/t/grpc-tools-in-node-programs-tries-to-access-internet-while-building/66118
