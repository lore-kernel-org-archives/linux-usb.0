Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798613841;
	b=sfVt2FxGXbBfIEJ60H1DXDKSqn28n/l5t59zk2O20a2Zj9T4T9BKyB7I1mCfA6fIjoy7
	 g4xbEbiWWU31vSLD+a9Asbk2sXeGBQpoEf/nq0szEFMq1LA1a1+xC3tnL5dSbNME2Ki5g
	 WsiGvAh1DZ77QTFFVBv6NJpEOp8kQPcPnQv+24jV86YqWEe39voiRoTnGhxhA5yhKQftx
	 7iGPino4mprVxlaMUaBFp1P/omGjm7r7FLY6oD4vSesLGQrAg4f+5WC7JZHmKzHGUl3pw
	 D/Mh27Szyib02hZuYzJmKs/VilQ5ObT8E+oKaL+ykwV1nWMc2h7aYNqUX8fjYrNS0Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
	b=TQJ7A5+M8OAertPzEOBtJ/JyPVBww7EU9Hr0iTs4bQLHuWi5zoQJ/DIQ6zrJLDCUNngK
	 gN4bNMGrSd3aq4jlFtx/1E9sf0oIZRlT7swqZsf2oUgiNUl6/cP+IkDc3L3kr94+lz+4e
	 TH/w/hdIl1DSYjR/tdLe7c7a9KvytuV3gwOjl2nMKubsN7E4jd8t7tNgfglxvHYG4SSk1
	 IU/jJ2ckVnbpMPtY3E3voGMcFqb5bHwsOc+MMDSv8FT5Ap31AyFrAWEUi2xTILLRv7eJU
	 GWsf3HFvo6J8F1+Il9cxg92AvVAN47ksE/nBOtmXoScOPuWqKRJ9R41UxKMZ/nunw4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bENKN/z/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7474606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 06:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7474606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bENKN/z/
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6de557d8be2so2616035a12.3
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 22:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798613839; cv=none;
        d=google.com; s=arc-20260327;
        b=TUIhV0AlPTZfr+usEGCWVFRBN4Y+v0qzqPlGJ6eokFoKOvOb71Mp5uVYYavSIiFyrc
         LRHzqcbRb6eWThbnvpufel6Le4NPM/U/C2HZrNPL+lhp2y0yj/Pog9n3NMSrV5jeqK7b
         pDNGPzx6SFIeFqE36OViAothDw19+CwMN33rv04kHcnMA9sSWBKLcS5pRn6e22DQRcyU
         IZELDCINbY0CNY5Kx3qzgRuloWhXq2agKIwn7vFT4QOvfWsP2m9BJz4uc0KKNHW48Mnu
         tXXuOINf9BlBB4JVXC6CBGjDbH0p7Ac+9ftS3eZxy9faFHzaQcO9Aj3j4xte0XUuFE/c
         oQzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        fh=RtUI/ltc0jOmZKGBbyW4xbPDNNVI8GWuNW/tfi+k9Z0=;
        b=MDlcyuhkXXFIE6yA2rbQwxgtLkt/5F3PK5FDZmSng9EMWa6BzNf7qbfZ8hViQa7wri
         T2kS1wS8JCwwKpp/jw8ALJEvEsBvSVwkSi0nBfy5lwlnWHhoKTREBeeez/cIZ6YylIKi
         Y5UAVCWCC34ygWU0T4sUWUJ1ZsiVHT+QpSkyA3rvHvi7OvnZYyc1yrwns0us7R0QnmVG
         J1eI+rvR1rbz+532CYwVC2E8wnCk2n0XScsr3Q6c6gIW/MtnWd8Tzb6+uNbHo/ThHMa3
         kvdTva0fwLEimrf2tDptYxqV1j8Dc/MqV1eWB7vOGKURWKwpzq2BHgLNsgIjbDyBpmM8
         9vDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613839; x=1799218639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        b=bENKN/z/iNc3SckURYFssIUQ/W7RAJr7HEHFR5SACArJVIeLvzcnIBpoN0HL3RPF3B
         BRBKcgP/vod3Y92OQI1BjW1A1uLk3hnFCnuMnXf2N/ka6uNRR7R3VImC1Mu3YvyLHEqJ
         RpYrfudWq8tyPr6YcmZHEGZEeCezA3IOWG0El+lHIY2Dh955tr2ZNMCNPytlrgdQsnKW
         VvdwdLBhpFxP+T0P0ajIc9eyB9blIOp8MmjRVNbhnoPU9UWwR/kIqrAk4796PVPpZDIO
         fpbg0WJ+Rybf1sOlf0e12FKBTmqtqXxaDPrrTqDuddg14mRxksPAZlywgfxA3Ry4I3c2
         ffRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613839; x=1799218639;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zyo8Uvl70VnZNmR2YsQ9M6GPNkURdagrhTelYspcjt4=;
        b=OT4u/LH1z6XxiZX/qIbwyubYMPipt8CXEvQxqc8jbjkt2a1vz1X5+Y3GjAlb5UNsrb
         vI0+XZQxru+pkafSZIb3T74s2Z7llhF480KZKISjjao58Qcc+YaZkgQW6hgzmaHANHKe
         omymIqIv4zA1DuZ/mC9D2lqTSxdTd/LLM9+7SHJa6Qc7AhETzFgLqZxrqvWyzQYivjo1
         xpn6pCjCpMkfvShZ9DXBvVTSMmO6o3Rte5yYmjnCceQ8Z2970l2gXc8TwxngdUYWr0bW
         2489FiotED8+CUwBmpIscfjT6QKVxVNchDHLa2omxv4bPM+gYBMo6Evy1pgbc9Dhpwz2
         3SBg==
X-Forwarded-Encrypted: i=1; AL+hErGiclN62ABfQ4QVpiH9tEGfN6pIuByQKSnKeAQzN6JQrIBx7voAwY1+3bLDFjge980+WauN0UqXRQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRnO2IFzoGQY9l4I+2SxxOaH0tRApe5CAz06w+j6JJTGtFFaED
	YLEEvcld6a1rFhjXlfZvfOm9Psq5P9UloV28PUjSpd6RzI3yArNc5BDII/hZ08Yxj14xXit2znx
	qhVoOfE6KXQ753Km8OhTVVqfcg/S0mSo=
X-Gm-Gg: AZFdTZem/j239XJovdHZJCWiYx0+9g1tviFnsNILlkVpiDo0VfiO/hulArENw9UDuEa
	VHJCLf9Fy5Wl6tQIXDMv6xkTbpekci3g4PVm6rOx8pctEXDAKJr1CGRsJMJv3fNYDeOVldfEOgI
	/u6qJRUNoyqYaplBF6q8tMZ/Wp57UjbVNsjuUFHhRpVjxlk2eRHwNk8mJx0eVHuxDtFrSM7VJIz
	jEWI9ONH+wEzU/L9hDOvtKe74nav294baZfTPlAtBuAIjYHzNUNmPPUQtrgHj9tKcc3EOzOog5J
	+XQkzf5E6+Tn2oqvnaXJU7eOPAPwc2Al6AVUv3GOp725/JmG8H4V5ty5CWATNWseyP4FwEhXjjJ
	lYwsZpI7HhONUs1uL8hnGB30r/t2k77cy71wm4NpIhKItDujSu+p0gd31ahR9y3Q3LXwnQF2XeX
	q3ePAxSEqsVAERnQ==
X-Received: by 2002:a05:6402:13d5:b0:6d3:7a3:300a with SMTP id
 4fb4d7f45d1cf-6d307a330cbmr13681090a12.22.1798613838921; Tue, 29 Dec 2026
 22:57:18 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 00:57:17 -0600
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
Date: Wed, 30 Dec 2026 00:57:17 -0600
X-Gm-Features: Aa3M54qMfIztvUCi0wMzXYGRDBDvxgw_P8Cx78vQd2oAGpOPcI_YkrATqjtJcUg
Message-ID: <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: superm1@kernel.org
Cc: bhelgaas@google.com, westeri@kernel.org, lukas@wunner.de, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com, 
	jcurzone@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mario,

I tested [PATCH v3 0/3] (applied cleanly onto v7.3.6-arch1, exact
diffstat match, local pre-enum workaround disabled, with
pci_acpi.dyndbg=+p and thunderbolt.dyndbg=+p) on my ASUS Zenbook S 16
(UM5606WA, AMD Ryzen AI 9 HX 370 / Strix Point, BIOS UM5606WA.321,
0000:00:01.1 [1022:150a], FADT PCIEXP_WAK=0) with an HP Thunderbolt Dock
G4 (Goshen Ridge 8086:0b26 + igc 8086:5502).

Short result: the series DOES eliminate the D3 PME MSI Unsupported
Request error and stale RootSta.PMEStatus, but it does NOT fix
Bugzilla #222327 on this machine. 0000:00:01.1 still remains stuck in
D3cold on both cold boot and awake hotplug because ACPI GPE 0x1A never
fires when the USB4 PCIe tunnel activates. Please drop my Closes: tag
from Patch 3/3 (or keep Bug 222327 open).

1. Quirk active and DPC not granted by _OSC:

  [    1.729275] acpi PNP0A08:00: _OSC: platform does not support
[SHPCHotplug AER LTR DPC]
  [    1.729733] acpi PNP0A08:00: OS native features: SHPCHotplug-
PCIeHotplug+ PME+ AER- DPC- LTR-
  [    1.746056] pci 0000:00:01.1: Disabling PME IRQ in D3 for USB4
tunneled root port
  [    1.746100] pci 0000:00:01.2: Disabling PME IRQ in D3 for USB4
tunneled root port

2. Cold boot (dock connected, workaround disabled):

  [    6.324557] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [    9.615009] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [    9.616023] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [    9.766017] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [   10.683739] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [   10.684382] thunderbolt 0000:c6:00.5: PCIe Down path activation complete
  [   10.685034] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

  State afterward (before touching lspci):
  - 0000:00:01.1: D3cold (suspended), wakeup_active_count=1
  - gpe1A: 1 (only the XHC3 wake at 9.615 s)
  - IRQ 33 (0000:00:01.1 PCIe PME, pciehp): 1
  - 0000:01:00.0 and enp96s0: ABSENT

3. Awake hotplug (unplug ~35 s, replug):

  [  168.395760] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): deactivating
  [  168.720124] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D3cold
  [  187.111061] thunderbolt 0000:c6:00.5: power state changed by ACPI to D3cold
  -- replug --
  [  221.574081] thunderbolt 0000:c6:00.5: power state changed by ACPI to D0
  [  223.466095] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [  224.732725] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [  224.734106] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

  State afterward (before touching lspci):
  - 0000:00:01.1: STILL D3cold (suspended), wakeup_active_count=1
  - gpe1A: STILL 1 (did not fire at all)
  - IRQ 33: STILL 1
  - IRQ 40 (0000:00:08.3 above NHI0/XHC3, stays in D0): 2 -> 4
  - 0000:01:00.0 and enp96s0: ABSENT

4. Register proof right after hotplug (`sudo lspci -vvnn -s 00:01.1`):

  Compared to unpatched 7.3.6 (which showed DevSta: NonFatalErr+
  UnsupReq+, UESta: UnsupReq+, and RootSta: PME ReqID 0009, PMEStatus+
  PMEPending+), [PATCH v3 0/3] clearly cleaned up those status bits:

    DevSta: CorrErr- NonFatalErr- FatalErr- UnsupReq-
    UESta: ... UnsupReq- ... (First Error Pointer: 00)
    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna+ CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus- PMEPending-
    DpcCtl: Trigger:0 Cmpl- INT- ErrCor- PoisonedTLP- SwTrigger- DL_ActiveErr-
    DpcSta: Trigger- Reason:00 INT- RPBusy- TriggerExt:00 RP PIO ErrPtr:1f

  And the instant lspci woke 0000:00:01.1 from D3cold, pciehp
  immediately enumerated 0000:01:00.0 and 0000:60:00.0 (igc / enp96s0
  NIC Link is Up 1000 Mbps). So the link was healthy (not disabled by
  DPC) and disabling PMEIE in D3 prevented the UR error, yet ACPI GPE
  0x1A still never signals GPP0 wake out of D3cold on UM5606WA BIOS
  321 (FADT PCIEXP_WAK=0).

5. Side effect to note in Patch 3/3:

  Because quirk_amd_usb4_rp_no_d3_pme_irq() clears pme_poll = false
  whenever acpi_pm_device_can_wakeup() is true, even the
  d3cold_allowed=0 (D3hot) polling fallback is disabled on systems
  where _PRW lists GPE 0x1A but firmware never fires it for GPP0.

(I did not run an s2idle test in this state because it would trigger
the same mid-suspend pciehp D3cold->D0 race and hard hang.)

Given that Joe Curzone's Strix Halo (ProArt PX13, BIOS HN7306EAC.314)
also has FADT PCIEXP_WAK=0 and exhibited the same stuck-in-D3hot/D3cold
behavior, what is the right path forward for AMD systems where GPE 0x1A
never wakes GPP0 from D3cold? Should Linux keep these Root Ports out
of D3 when FADT PCIEXP_WAK is clear (or via another AMD wake check), in
addition to preventing pciehp hot-add during pci_pm_suspend()?

Happy to test a v4 or any additional diagnostic patch on this machine.

Thanks,
Marco
