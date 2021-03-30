From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs: remove failing integration test
Date: Tue, 30 Mar 2021 18:33:55 +0000
Message-ID: <118072.c810485618@nixpkgs.nixlore.dev>
In-Reply-To: <118072@nixpkgs.nixlore.dev>
References: <118072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118072#issuecomment-810485618
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks mweinelt, I agree there is no issue here. The test is not "building firefox", it depends on firefox, like it depends on linux and systemd.
