From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Service starts up before network; and doesn't shutdown properly
Date: Sat, 29 Oct 2022 11:00:13 +0000
Message-ID: <103158.c1295803022@nixpkgs.nixlore.dev>
In-Reply-To: <103158@nixpkgs.nixlore.dev>
References: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158#issuecomment-1295803022
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this has been backported to the 1.5 branch: https://github.com/containerd/containerd/pull/6509
