From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zammad: use fetchYarnDeps
Date: Wed, 06 Sep 2023 11:43:21 +0000
Message-ID: <253576.r1613133015@nixpkgs.nixlore.dev>
In-Reply-To: <253576@nixpkgs.nixlore.dev>
References: <253576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253576#pullrequestreview-1613133015
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

![change has +6 lines, -22,258](https://github.com/NixOS/nixpkgs/assets/1239929/e9ab959e-c9f0-41f1-b04a-8c5269e0a886)
Beautiful. If it builds, then lgtm

One question though: should this be treewide, changing all `yarnEnv` invocations?

Reviewed-by: Radvendii <Radvendii@users.noreply.github.com>
