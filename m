From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with wireshark package
Date: Tue, 02 May 2023 18:30:35 +0000
Message-ID: <227512.c1531953366@nixpkgs.nixlore.dev>
In-Reply-To: <227512@nixpkgs.nixlore.dev>
References: <227512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227512#issuecomment-1531953366
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue: Wireshark icon is not uniform**

I don't know if this is related to Dash to Dock extension
`gnomeExtensions.dash-to-dock`

More details below:

![Screenshot from 2023-05-02 20-28-31](https://user-images.githubusercontent.com/23100970/235753930-41994d81-9856-434e-9043-167ae0aa4219.png)

![Screenshot from 2023-05-02 20-28-26](https://user-images.githubusercontent.com/23100970/235753963-85aa0b44-b1cc-446d-a96e-67322fedee92.png)

Same issue on following ranges but more test should be performed

8px -13px icon version 1
14px -16px icon version 2
17px - 29px icon version 1

probably there are two icons new and old one. One should be removed
