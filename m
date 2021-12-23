From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: fix build dependency on glib-networking
Date: Thu, 23 Dec 2021 15:10:34 +0000
Message-ID: <151599.r839426905@nixpkgs.nixlore.dev>
In-Reply-To: <151599@nixpkgs.nixlore.dev>
References: <151599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151599#pullrequestreview-839426905
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the PR @poelzi.

The addition looks good to me.
`nixpkgs-review pr 151599` also succeeded:
```
10 packages built:
citrix_workspace citrix_workspace_20_04_0 citrix_workspace_20_06_0 citrix_workspace_20_09_0 citrix_workspace_20_10_0 citrix_workspace_20_12_0 citrix_workspace_21_01_0 citrix_workspace_21_03_0 citrix_workspace_21_06_0 citrix_workspace_21_08_0
```
Can't actively test the function of the packages, as i don't have access to any citrix environments anymore.

Reviewed-by: pmenke-de <pmenke-de@users.noreply.github.com>
