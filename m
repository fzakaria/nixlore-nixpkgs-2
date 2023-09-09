From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: disable security features by default
Date: Sat, 09 Sep 2023 09:50:13 +0000
Message-ID: <253982.r1618607125@nixpkgs.nixlore.dev>
In-Reply-To: <253982@nixpkgs.nixlore.dev>
References: <253982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253982#pullrequestreview-1618607125
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fully agree on this; buildFHSEnv has never been a sandboxing tool, just a compat layer.

Would like the opinion of @illegalprime and @jonringer on this though before I merge.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
