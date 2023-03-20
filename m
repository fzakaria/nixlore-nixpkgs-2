From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 11.0.3 -> 11.0.4
Date: Mon, 20 Mar 2023 18:31:21 +0000
Message-ID: <222178.r1349184038@nixpkgs.nixlore.dev>
In-Reply-To: <222178@nixpkgs.nixlore.dev>
References: <222178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222178#pullrequestreview-1349184038
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes looks good to me.  However, it seems that the following datasets have updated: G4NDL (4.6 to 4.7), G4EMLOW (8.0 to 8.2).  Would you be able to add these updates to this PR, or should I make a separate one?

The new sha256s are: 

G4NDL 4.7 = sha256-fn09JiEQLcYU91OtkocwopDRlmDu2WMEqdJLRT1nAwk=
G4EMLOW 8.2 = sha256-PXdoJk/1pTvLlgh2BLvhHGC3/qkKqsj30SUhg+Go5Cc=
