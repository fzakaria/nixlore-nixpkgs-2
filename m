From: "shinzui" <shinzui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Sat, 01 Oct 2022 16:31:16 +0000
Message-ID: <99280.c1264414296@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1264414296
X-GitHub-Login: shinzui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why it's not supported on `aarch64-darwin`?

```
error: Package ‘gke-gcloud-auth-plugin’ in /nix/store/69l88zcx53mg0zqmxjamnp0srnn7whyr-source/pkgs/tools/admin/google-cloud-sdk/components.nix:169 is not supported on ‘aarch64-darwin’, refusing to evaluate.
```
