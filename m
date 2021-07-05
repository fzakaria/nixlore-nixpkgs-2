From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver causing boot to hang with networking error
Date: Mon, 05 Jul 2021 06:26:12 +0000
Message-ID: <128591.c873839145@nixpkgs.nixlore.dev>
In-Reply-To: <128591@nixpkgs.nixlore.dev>
References: <128591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128591#issuecomment-873839145
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:  the same problem occurs on my other workstation.  Both are Xeon workstations with Asus motherboards and the same Nvidia video cards.  They're using different network adapters though.

Workstation 1:
- motherboard: [Asus Z11PA-D8](https://www.asus.com/us/Commercial-Servers-Workstations/Z11PA-D8/)
- video cards: 2x [MSI Geforce GTX 1070 Gaming X](https://www.msi.com/Graphics-Card/GEFORCE-GTX-1070-GAMING-X-8G.html)
- network adapter: [Asus PCE-AC88 PCIe Adapter](https://www.asus.com/us/Networking-IoT-Servers/Adapters/All-series/PCE-AC88/)

Workstation 2:
- motherboard: [Asus Z10PE-D8 WS](https://www.asus.com/us/Motherboards-Components/Motherboards/Workstation/Z10PED8_WS/)
- video cards: 2x [MSI Geforce GTX 1070 Gaming X](https://www.msi.com/Graphics-Card/GEFORCE-GTX-1070-GAMING-X-8G.html)
- network adapter: [Panda Wireless N600 USB Adapter](http://www.pandawireless.com/pandaN600ant.htm)
