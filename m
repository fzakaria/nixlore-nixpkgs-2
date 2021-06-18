From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: add 21.04.0.11
Date: Fri, 18 Jun 2021 12:32:44 +0000
Message-ID: <127254.r687356759@nixpkgs.nixlore.dev>
In-Reply-To: <127254@nixpkgs.nixlore.dev>
References: <127254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127254#pullrequestreview-687356759
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes to the package look good to me.
I though have some issues with the new version.
When launching applications i get multiple UI error messages:
![image](https://user-images.githubusercontent.com/898922/122560679-2b218200-d041-11eb-9940-97d2b16d0f07.png)
![image](https://user-images.githubusercontent.com/898922/122560691-2f4d9f80-d041-11eb-9e52-5b72e2a27c4e.png)

After dismissing, the application starts normally.
I've run into the same problem, when trying to update the package myself a couple of weeks ago, but didn't have the time to debug it yet.

Does this issue also happen in your environment?
Would be good to known, if this is a general issue or only on my particular setup.

Thank you and kind regards.
