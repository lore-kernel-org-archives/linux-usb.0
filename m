Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420046;
	b=5B4V2vKSFGjzTFPFmbLDZeZcDEwxDC/9pwgRDADy6QNRCxGbflErlK2rEZeY1krZlJk0
	 MHwjc9fs2LtoWS6hpDPKVizFh2MiHELgwS4Sw2wtwJHgpjzVjatuUj8dpKvbEwiRRzD4e
	 kvwdiEyCx/VR11Eyz4PGxEGbv41/2LNjljdxBE7go040FM6A4bAfddxiFMlSVDWCEO/3k
	 XIWmwjdCFH2ve86kM1d2WMqpSLrhr73kJs2YkTONv42k8x7l9y/a6H8OFOGwVCWuJfr+Q
	 hfWg0ZIfYl7ovdZRGQqHgwRn0/m3xw3dYoFnW8aW21GKpJSlinwmBOoTUkryPIp0D/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420046;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mcsbZKYFxJGSs26DJccFjEld7zLnJ+WoU6h/hHfRQ9U=;
	b=01SkhaPiT4NPjJRHEVAktX0q9omh3uXpOzBoCKhi8Mm5d+O1KmOW4/Ia18FsgFVxeEQy
	 O7yMbMEBffvQWOXq8UdhSsvZAxj98AVJanbdeD3eZh7pDSkLTj/Miu4T3OZj+CkDun/qF
	 Okd/+dXqfpl4FQFF33MtxF0Jk/3SaMeqrTJTiNpRg8Uh2086K5a22eEdN68+5wjaW8sUH
	 PsV73vxA8aBlul4dDWpJjA13DbiSC3nm4M9/Vjf96SYN87qc7G82Rtq9Hh82qjoKokciZ
	 L8U7w2oYh9Z/scqBAq+xnpzXUR1S11BMdB+Tj8I9wsQJ/sxsKqK5IHqiuk4A8kWNUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=RHlG9Bd+;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89302606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 01:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89302606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=RHlG9Bd+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798420042; x=1798679242;
	bh=mcsbZKYFxJGSs26DJccFjEld7zLnJ+WoU6h/hHfRQ9U=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RHlG9Bd+ljadsaDxphNInMyeg33YN7BGwfeFOxzA+xPFn8wCM1paljzDSTEUVgDxp
	 W4rZJeEQphOhnnu4Nj4i94j7Lnp40IxAe1ntVt4LiLqbxrp3GNLA12uh38s67F55Rc
	 VkMGCFoxIATK5RxtF2HOq5WkYd8MSL0zdIcTbwz3uv90WT32YHHQc//ULNf0G3Tsru
	 RN13PjVOM/r1hjsTliAEpUlKJXCLfN9NwcYZiRIUMtACtt0532OfBfjmz4OU/EB4wt
	 fxfAtBYN5JY1DIlJYBfdk3BX6K9NUtbWvFR7wKvmDh4NNOVf2tg+HI/7lBSUViCX4I
	 D6lZdHMsPNHpg==
Date: Mon, 28 Dec 2026 01:07:19 +0000
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
From: Eduardo Moraes <moraes.eduardo@proton.me>
Subject: xhci: spurious reboot on S5 poweroff on ASUS TUF GAMING B550M-PLUS (1022:43ee), fixed by XHCI_SPURIOUS_WAKEUP
Message-ID: <aur3UA9P6DSwSi3Mnf-S9rb7K-ByEeMhYKRIJ9_lvxk_KFCGXMSfdyfg2lPHQgZBpb3ezjvYDCv7KNafaHLv1bhZPDC5EMMGMEG35BZ2_Ig=@proton.me>
Feedback-ID: 46365477:user:proton
X-Pm-Message-ID: 0620c8cf4a58d5241284de055926dc57e522b259
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,

I am seeing an immediate reboot after poweroff (S5) on an ASUS TUF GAMING
B550M-PLUS motherboard when "Power On By PCI-E" (Wake-on-LAN) is enabled
in the BIOS, which appears to be caused by a bug in the motherboard and
could be fixed by enabling quirks for this chipset.

My setup:
- Motherboard: ASUS TUF GAMING B550M-PLUS
- UEFI version: 3645
- CPU: AMD Ryzen 7 5800X
- Kernel: 7.3.11-300.fc45.x86_64
- Linux Distribution: Fedora Workstation 45

Problem behavior:
- On Windows 11 with the same BIOS settings, shutdown (S5) works normally
  and the system stays off.
- On Linux, suspend-to-RAM (S3) works normally and stays suspended.
- On Linux, poweroff (S5) causes the system to power back on immediately,
  even with the Ethernet cable unplugged and all /proc/acpi/wakeup and
  /sys/bus/pci/devices/*/power/wakeup entries disabled.
- Unloading the r8169, iwlwifi, and btusb drivers before poweroff doesn't
  stop the reboot.

Isolating which xHCI controller is the problem:
My system has only two xHCI controllers, noted below.

1. 02:00.0 AMD 500 Series Chipset USB 3.1 XHCI Controller [1022:43ee]
   Subsystem: ASMedia Technology Inc. [1b21:1142]
2. 0b:00.3 AMD Matisse USB 3.0 Host Controller [1022:149c]
   Subsystem: ASUSTeK Computer Inc. [1043:87c0]

- Unbinding only 0000:02:00.0 from xhci_hcd before poweroff: system stays
  off.
- Unbinding only 0000:0b:00.3 from xhci_hcd before poweroff: system
  reboots.

Subsequent quirk testing via kernel parameter:
- xhci_hcd.quirks=3D8192 (XHCI_SPURIOUS_REBOOT): still reboots.
- xhci_hcd.quirks=3D262144 (XHCI_SPURIOUS_WAKEUP): fixed, system stays off.

Relevant lspci output for 02:00.0:
02:00.0 USB controller [0c03]: Advanced Micro Devices, Inc. [AMD] 500 Serie=
s Chipset USB 3.1 XHCI Controller [1022:43ee] (prog-if 30 [XHCI])
=09Subsystem: ASMedia Technology Inc. ASM1042A USB 3.0 Host Controller [1b2=
1:1142]
=09Capabilities: [78] Power Management version 3
=09=09Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D55mA PME(D0-,D1-,D2-,D3hot+,=
D3cold+)
=09=09Status: D0 NoSoftRst+ PME-Enable- DSel=3D0 DScale=3D0 PME-

I've opted not to submit a patch directly before having this discussed
here. I'd like to know if there's any additional debugging info I should
collect. I'm happy to test patches or send one if you point me to the
preferred approach.

Disclosure: I've used an LLM to help guide the troubleshooting steps and
do the research for this report, but all tests, outputs, and hardware
verification were performed manually, by me, on my machine.

Thanks,
Eduardo Lima Moraes
