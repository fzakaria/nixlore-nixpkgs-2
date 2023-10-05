From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-script: 0.32.0 -> 0.34.0
Date: Thu, 05 Oct 2023 07:01:59 +0000
Message-ID: <259117.r1659017062@nixpkgs.nixlore.dev>
In-Reply-To: <259117@nixpkgs.nixlore.dev>
References: <259117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259117#pullrequestreview-1659017062
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
.cache/nixpkgs-review/pr-259117 via ❄️  impure (review-shell) 
❯ echo 'println!("Hello, World!");' > hello.rs

.cache/nixpkgs-review/pr-259117 via 🦀 v1.72.0-nightly via ❄️  impure (review-shell) 
❯ rust-script hello.rs
Hello, World!
```

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
