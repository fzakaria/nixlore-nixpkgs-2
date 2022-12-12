From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Mon, 12 Dec 2022 09:06:36 +0000
Message-ID: <203171.c1346126598@nixpkgs.nixlore.dev>
In-Reply-To: <203171@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#issuecomment-1346126598
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Admittedly, most of the changes to the test are more about cleaning it up and making it more representative of real world use. I think those changes were necessary in order to add testing for what I actually wanted to test, but I suppose it could possibly have come in the form of a separate commit. Let me know if you would like the more generic changes split out into their own commit.
