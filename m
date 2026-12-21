Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836911;
	b=nbw29NLQ11QDsRHLecpWpeXTHc3+46geEJBBW197H09aKiebVdLfYG9cRFYUhYkRVlHm
	 WXIwlZ+GEKcrJ1MfMp30cnIappNi5G1M+hDypGIM1lkiuKLJ+omLvjBiLzOCVXhf3IMja
	 ljnj5JS3Jawiwg5TdBDFBe84vDIrILi6kvTRXWR+EtPxAzO/QRrUBKbn59Zq7YL1jz8+p
	 vtEmzcHNs7Q6ulFn11sxN8u4B/XbIi1v7fxiFI8GG0G9xqweQNJromLyyFV2MP3qzGDYI
	 nttb3862oYBrvsr8IBR5EuAI0HN7b9XPaN4ZMiyisFLKYKWTN9uRaBLqiLS+tAyuCbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836911;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gFyeVvO2qcQNFvss3BQqjukKx2Sfr8mxp2EN8yT0wXU=;
	b=REbR08bfLYGincem68YMynC1mxoT/X3h3pp1uflAd3PwfeUp+PlCowWUx3L0Wy4AJEdh
	 PRe7y69PgXfi5RxiiDGrXr+iZE7gFpls+1LFo5BIQiMUvnixhV+S34R1dENd5dHY8xxuk
	 dw6yDHtbncE1zBnb3noKLHig5dWZE7KjdPge2ENQfnksqSsQp5mwMmBUmT0kAEWaX1Vip
	 VBezMxlkHSCUgNyBuXGAE/q9Uj5h6PFXLdYFa6QKIvaJ2IdrC2t1QgdW4ZyhlTb/9zTEP
	 4NhYLX+uU1IFtBSfOkzdsa/hQHaSvMuJv7fxKTaNdkOApOyzP0VaBIqLXl8Mm+RXDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZu00X9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78065606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 07:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZu00X9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3881F000D9;
	Mon, 21 Dec 2026 07:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836911;
	bh=gFyeVvO2qcQNFvss3BQqjukKx2Sfr8mxp2EN8yT0wXU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kZu00X9yZdquokJvEEuAr8fxMs+E2iUD8TY+ZSVGH9cj3Z6j6xoa/O6tvCO1USXtE
	 N5N4UI5IFPQaTm35AMYt7te4CmSG0UeQ1r2E3qAzjcF4nz7LlJxYIThwt5pmpHC+u2
	 Erpp0+IcE3qTY4BoOyOYnteQdGdxdzPb2AJE/pw5tWmktR5oeVGYfP61CGYRTVUzF9
	 r+ALyqSZ7yGmXDBopBkkEvvLmEJzAqxUpWeFus6oVg0qV8SLREfhm8NMDMAWtgR3A8
	 GvliRDDWv2prW7odWsdEKKDlk64Gg/LalFi8Lv9+eVvr3Wf2hLUbYzgsR0uHajs9UG
	 G4BpWWhLgHxlA==
Date: Mon, 21 Dec 2026 09:08:27 +0200
From: "westeri@kernel.org" <westeri@kernel.org>
To: Jos Otto <jos@jotlin.nl>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Yd Tseng <Yd_Tseng@asmedia.com.tw>
Subject: Re: hunderbolt: DP IN resources not re-added after resume  (s2idle
 and hibernate), ASMedia ASM4242 on AMD, v7.3.9
Message-ID: <20261221070827.GB8451@qnap.lan>
References: <sYJ4kzApok0lz9S_rKSa7d31pAJVoqkZL9y4Oy8ma9snMnhJL91eDB-pB2Hbm-bDiSnadXgEIYxCV1ofUyocA9dFP5SHkgxOdbaEhfNZRFk=@jotlin.nl>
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
Content-Disposition: inline
In-Reply-To: <sYJ4kzApok0lz9S_rKSa7d31pAJVoqkZL9y4Oy8ma9snMnhJL91eDB-pB2Hbm-bDiSnadXgEIYxCV1ofUyocA9dFP5SHkgxOdbaEhfNZRFk=@jotlin.nl>

Hi,

On Sun, Dec 20, 2026 at 12:28:11PM +0000, Jos Otto wrote:
> Hi,
> 
> After resuming from suspend (s2idle) or hibernation with a
> Thunderbolt 4 dock connected, the monitors on the dock stay dark.
> The log shows the host's DP IN adapters are never re-added to the
> driver's resource list, so no DP tunnel is created. Unbinding and
> rebinding the NHI after resume fixes it. Replugging the dock cable
> does not.
> 
> Hardware
> Laptop: Asus ROG Strix G16 G614FR_G614FR G614FR.316
> CPU: AMD Ryzen 9 9955HX3D (iGPU: Raphael)
> dGPU: NVIDIA RTX 5070 Ti, driver 620.85.02 (open module);
> dock monitors appear on the NVIDIA GPU (DP-3.x MST)
> USB4: ASMedia ASM4242 host router [1b21:2425] at 68:00.0
> and xHCI [1b21:2426] at 67:00.0, subsystem ASUS
> [1043:20af]

This should be fixed in ASMedia firmare 20260520 and later. Have you
checked whether there is one available for your board.

> Dock: HP Thunderbolt 4 Ultra 180W G6, two 4K monitors
> Kernel: 7.3.9-300.fc45.x86_64 (Fedora 45)
> Sleep: only s2idle is available (/sys/power/mem_sleep)
> 
> Steps (reproduced 5 out of 5 attempts, suspend and hibernate)
> 1. Boot with the dock attached; monitors work.
> 2. systemctl suspend (or hibernate), then resume.
> 3. Monitors on the dock stay dark; kscreen sees only eDP-1,
> all DP connectors report "disconnected" in sysfs.
> After hibernate the keyboard behind the dock also resets
> every 1-2 s and xhci_hcd 0000:67:00.0 logs "bad transfer
> trb length 49152"; after suspend USB works.
> 
> Log (thunderbolt.dyndbg=+p)
> Boot, docked:
> 0:10: DP IN resource available
> 0:11: DP IN resource available
> Suspend:
> 0: released DP resource for port 11
> After resume (s2idle), the dock's DP OUT comes back but the
> host side never does:
> 3:14: DP OUT resource available after hotplug
> looking for DP IN <-> DP OUT pairs:
> no suitable DP IN adapter available, not tunneling
> No "DP IN resource available" line appears anywhere after
> boot. Same result in a second cycle, and when the dock moves
> its output to 3:13.
> After hibernate restore, the driver discovers PCI, USB3 and DP
> tunnels left by the boot kernel, deactivates all three,
> re-activates only PCIe and USB3 ("tunnels restarted"), and
> nothing DP-related follows.
> 
> Workaround
> echo 0000:68:00.0 > /sys/bus/pci/drivers/thunderbolt/unbind
> sleep 3
> echo 0000:68:00.0 > /sys/bus/pci/drivers/thunderbolt/bind
> After this the monitors return, and after hibernate the keyboard
> reset loop also stops. thunderbolt.host_reset=0 made no
> difference, and replugging the cable did not help.
> 
> Other
> PCIe AER errors from 0000:37:00.0 and 0000:05:00.0 [1b21:2421]
> (correctable 0x00002000 plus non-fatal uncorrectable 0x00100000,
> UnsupReq) are logged from boot on, before any sleep.
> 
> This looks like the problem described in "[PATCH RFC] thunderbolt:
> Re-add DP resources on resume" (Sep 2025) and may overlap with
> "[PATCH v2 0/2] thunderbolt: Fix S4 resume incongruities"
> (Jan 2026). I could not tell whether 7.3.9 contains them. Is
> there a tree or patch I should test? Happy to test patches or
> provide more logs.
> 
> Thanks,
> jos Otto
