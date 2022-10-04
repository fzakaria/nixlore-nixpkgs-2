From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python module tensorflow-bin
Date: Tue, 04 Oct 2022 16:05:39 +0000
Message-ID: <194217.c1267234378@nixpkgs.nixlore.dev>
In-Reply-To: <194217@nixpkgs.nixlore.dev>
References: <194217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194217#issuecomment-1267234378
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



error: builder for '/nix/store/cd3j3ilh7zfb4arxymc2gyf1h3l0w7rn-tensorflow-2.10.0-deps.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > INFO: 0 processes.
       > Analyzing: 2 targets (288 packages loaded, 4563 targets configured)
       >     currently loading: @local_config_rocm//rocm
       > FAILED: Build did NOT complete successfully (288 packages loaded, 4563 targets\
       >  configured)
       >     currently loading: @local_config_rocm//rocm
       > FAILED: Build did NOT complete successfully (288 packages loaded, 4563 targets\
       >  configured)
       >     currently loading: @local_config_rocm//rocm
       >
       For full logs, run 'nix log /nix/store/cd3j3ilh7zfb4arxymc2gyf1h3l0w7rn-tensorflow-2.10.0-deps.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/b0xavx8sl1abns5kwdny3mscahdqmp9d-tensorflow-2.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zfmr1smlyrm3plcwv3vzqlkxmfmmspdx-python3.10-tensorflow-2.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r487r9slxbv6yxbszwkvvajyjw503465-python3-3.10.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n12il73h96rc28baif56j517wlckpjli-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z065vy58528a7zswgi5h3y7r2ns3fmky-darwin-system-22.11.20221004.d51fd78+darwin4.02d2551.drv' failed to build
Already up-to-date.
