From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVE-20221017-0001: PolyMC appears to be compromised
Date: Mon, 17 Oct 2022 21:57:36 +0000
Message-ID: <196460.c1281545029@nixpkgs.nixlore.dev>
In-Reply-To: <196460@nixpkgs.nixlore.dev>
References: <196460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196460#issuecomment-1281545029
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a patch we can apply to disable the online updating features to make it safe?

This would make the launcher at least mostly unusable (though it might be cached for existing users). The game and mod loaders are downloaded via the meta repository.
