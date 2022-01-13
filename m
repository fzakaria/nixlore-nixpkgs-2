From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] staging-next: 21.11 iteration 5 - 2022-01-11
Date: Thu, 13 Jan 2022 09:17:13 +0000
Message-ID: <154489.c1011943801@nixpkgs.nixlore.dev>
In-Reply-To: <154489@nixpkgs.nixlore.dev>
References: <154489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154489#issuecomment-1011943801
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce the `libuv` failure on `aarch64-linux` causing a lot of `aarch64-linux` regressions on the community machine, a bit annoying. Either need to restart the offending jobs or disable the offending test (which is failing whyever in this instance).
