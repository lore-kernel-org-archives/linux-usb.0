Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.97.204.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595212;
	b=KLLK/A1D7wIQcpXZVhnyOD7proWorbF75uGjwaLJhLvkEJaV/uz5h1itL/DuCChG8os0
	 hx7xYLRHrMTyjDiHjzPUTa9qMpsdyP0pAnya9Z0MrSOsL6/C/4xVmKVddT3dcfnnc0QGN
	 pEwmmxIqeniHJBFndG+4mP2w5p9o7BqY1Hei1mAAeO2Vj4943J5nas3khwViuDZ27xIHE
	 sA7ywdlauPogA1nXJc+zqFjH9Cxh/QfZC6Jc2PKCYd495lyESs/i1CEX7kfceyMC1AKF7
	 zX5xajRVPvOOvnNk47SxDKbMFfSnh1fm4M2+ImtHHoSpBys4FyVBlUxaMJaH00DCNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-FN-MUUID:X-Scan-TS;
	bh=Ygi6E3ht0GwJIavIPoXt0sjg5kd/XSW0310SYO/y3CQ=;
	b=BH0IkFLtGzzjHtcrq9FfaiI+yXgnwiJ0Y+vcSTHC8Q3ZaCybWDyB2ZEqzIX/Xv2c0K06
	 GWwLo79mve1ujtEXARARhQ/WpswfYEfvECCCHMnr3a7uIczciqENIySNJAQDTjjPJX8tz
	 KzDYLpd64ISXs3GHwKm1liXMNukdtLr6QdVAqFpeEOJXn5NNcmRTyVeXZNdEjjQm6NNGi
	 nVdURv+diGAgN7Smp1z+SxjwuEL+FfUYeyx27nJdTMJ7Cnb9/qDMqVe0ldY3qty3dJ2UF
	 mzTTTgxzwCcaGlh5E27khZADwXPZBgl5Xdn4k1TyQKPkFeBsUAeVOKDEUmOuJ9kInug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=freenet.de;
	spf=pass smtp.mailfrom=freenet.de;
	dkim=pass header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=ycvNz6nK;
	arc=none smtp.remote-ip=194.97.204.12
Received: from mout.freenet.de (mout.freenet.de [194.97.204.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06C2606A336
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06C2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=freenet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=freenet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=ycvNz6nK
Received: from [2001:748:400:3319::4] (helo=sub6.mail.fnrz.de)
	by mout5.mail.fnrz.de with esmtpa (ID damir.lisak@freenet.de) (port 25) (Exim 4.98.2 #2)
	id 1xeWd2-00000001Byt-0xF8
	for linux-usb@vger.kernel.org;
	Fri, 18 Dec 2026 13:00:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=freenet.de;
	s=mjaymdexmjqk; h=Content-Transfer-Encoding:Content-Type:Subject:From:To:
	MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=Ygi6E3ht0GwJIavIPoXt0sjg5kd/XSW0310SYO/y3CQ=; b=ycvNz6nKiLUUr1shxhcszdKZvd
	375uTZ8gin7oQeVZ4PDMtUpvtNc0GtubzvmrDUB1G+lc/PIR/MKYKulonkM9LAR5VJ4RxsW2EgvZS
	8j7tmZu3Pm/hjlNmm1tcB7kV7hfNznLdqRNu6lUKzNKFWC46EaqdZt3/d91oZSU1wAEwVPaGsVAoI
	0dAvR9v1Sb5dVripQcn7gHsS5HGP+gIdUKsghjEOVv8ZrVZDAJevor+vGFRB+Khd00mrkf7TUkC8c
	zhYMoeHXz0xHCOL+/SiCWZSJ84pjRHd84ETzA+t92vci4hZ8HD36QZ/kVWa3s3YSqbYZ7Rj7Ow9Wz
	ftbsE6/w==;
Authentication-Results: freenet.de;
	iprev=pass (ipservice-092-208-062-143.092.208.pools.vodafone-ip.de) smtp.remote-ip=92.208.62.143;
	auth=pass (PLAIN) smtp.auth=damir.lisak@freenet.de
Received: from ipservice-092-208-062-143.092.208.pools.vodafone-ip.de ([92.208.62.143]:58482 helo=[192.168.178.24])
	by sub6.mail.fnrz.de with esmtpsa (ID damir.lisak@freenet.de) (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (port 587) (Exim 4.98.2 #2)
	id 1xeWd2-00000000R2S-0OaF
	for linux-usb@vger.kernel.org;
	Fri, 18 Dec 2026 13:00:04 +0100
Message-ID: <2a8908de-7fdb-414e-a9b1-f651518fabe5@freenet.de>
Date: Fri, 18 Dec 2026 13:00:03 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-usb@vger.kernel.org
From: Damir Lisak <damir.lisak@freenet.de>
Subject: USB4/Thunderbolt: AMD Strix Halo host router reset breaks HP
 Thunderbolt Dock G4 tunnels (igc PCIe link lost / DP resource allocation
 failed)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-FN-MUUID: 17975952044EA6B00C632EO
X-Scan-TS: Fri, 18 Dec 2026 13:00:04 +0100

Hello list,

I'd like to report a USB4/Thunderbolt tunnel failure with an HP 
Thunderbolt Dock G4 on an AMD Strix Halo (Ryzen AI) laptop. A kernel 
boot parameter changes which tunnel fails, suggesting the driver's USB4 
host router reset interacts badly with firmware-established topology on 
this platform.

*System*

  * Laptop: HP EliteBook X G1a 14", AMD Strix Halo (board 8D08), BIOS
    X88 01.07.02
  * USB4 host router: AMD USB4 Router 0/1 at 0000:c5:00.5/.6
  * Dock: HP Thunderbolt Dock 120W G4, Thunderbolt NVM 45.83, dock fw
    1.5.29.0
  * Dock NIC: Intel I225-LMvP (8086:5502), driver igc, behind Intel PCIe
    switch (8086:0b26) at 0000:01:00.0 → 0000:07:00.0
  * Distro: Tuxedo OS 24.04.5 (Ubuntu 24.04 base)
  * Kernels tested: 6.17.0-124040, 7.0.0-113042, 7.0.0-114044 (all
    *-tuxedo builds)
  * Dock firmware current; HP has no newer firmware and declined Linux
    support

*Symptom*
Cold boot with the dock attached: dock authorized at 40 Gb/s 
(boltctl/sysfs), dock USB devices enumerate, but the Ethernet controller 
is missing from lspci/ip link. RJ45 left LED blinking, right off. 
External monitor on the dock also takes very long to appear or stays 
dark. Recurs on most boots; a dock power-cycle + EC reset reliably 
restores it, but it returns next day.

Kernel log with default thunderbolt.host_reset=Y:

thunderbolt 0-2: new device found, vendor=0xf0 device=0x488
thunderbolt 0-2: HP Thunderbolt Dock G4
...
igc 0000:07:00.0: PCIe PTM not supported by PCIe bus/controller
igc 0000:07:00.0 (unnamed net_device) (uninitialized): PCIe link lost, device now detached


With thunderbolt.host_reset=false on the kernel command line:

igc 0000:07:00.0 eth0: MAC: 24:fb:e3:e7:43:79
igc 0000:07:00.0 enp7s0: NIC Link is Up 1000 Mbps Full Duplex
thunderbolt 0000:c5:00.5: 0: failed to allocate DP resource for port 7
thunderbolt 0000:c5:00.5: failed to release unused bandwidth


 > Ethernet (PCIe tunnel) works, but the DisplayPort tunnel fails and 
the external monitor on the dock is not detected.
Disconnecting and reconnecting the dock while running restores video but 
loses Ethernet again (failure migrates).

*Question*
Is this a known issue with host router reset on AMD USB4 hosts?
Does the driver need to handle firmware-established DP/PCIe tunnels 
differently, or is there a recommended parameter combination (e.g. 
thunderbolt.host_reset with start_icm/bw_alloc_mode)?
I can provide full dmesg, boltctl list, and /sys/bus/thunderbolt/devices 
content from failing and working boots.

Thanks,
Damir Lisak
Dielheim, Germany


