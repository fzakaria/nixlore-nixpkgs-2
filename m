From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: false-positive warning about provisioning with secureJsonData
Date: Mon, 22 Dec 2025 11:32:44 +0000
Message-ID: <253190.c3681676392@nixpkgs.nixlore.dev>
In-Reply-To: <253190@nixpkgs.nixlore.dev>
References: <253190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253190#issuecomment-3681676392
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the bigger delay :D 

> In "apparently it's there in jsonData", is the "it" a httpHeaderValueN?

Exactly.
If this only cares about `secureJsonData`, I'd argue that this is a bug to be filed against upstream.
