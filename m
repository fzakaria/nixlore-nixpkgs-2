From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/artifactory: init at 1.9.0
Date: Sun, 31 Jan 2021 13:43:12 +0000
Message-ID: <111364.c770384579@nixpkgs.nixlore.dev>
In-Reply-To: <111364@nixpkgs.nixlore.dev>
References: <111364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111364#issuecomment-770384579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/h850l0r7ylmv6mq8xk5vqd2cx4khf9x5-artifactory_exporter-1.9.0-go-modules':                                                                 wanted: sha256:18piysgiw62qhbv4zlr4lyl872h7xmpz2cxskchvfh73rpcz9izj                                                                                                                         got:    sha256:1594bpfwhbjgayf4aacs7rfjxm4cnqz8iak8kpm1xzsm1cx1il17                                                                                                                       cannot build derivation '/nix/store/sz330gjfvn335r72a3v11p1k262469gk-artifactory_exporter-1.9.0.drv': 1 dependencies couldn't be built                                                      cannot build derivation '/nix/store/i81w4hnbw9kczapnx11hmbx1hngfbplc-env.drv': 1 dependencies couldn't be built
```
