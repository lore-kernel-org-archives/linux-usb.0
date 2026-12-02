Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228661;
	b=S7WGKzL1TfSqrr30wwkaq2qTIOl9nDm/h2fg1hAYbytV0Qh9D0CxtkIXOiX391JRfqPZ
	 fBbN55zyFWOFpP2uE+CZTfBuXNhox57zV93vcmKDgcHF7A1d1jnW9yrTWO7reecbFqpfN
	 mVhe3hB+92z0K4a0ArHB+dRfAdx6NHILXi8+x2G2a+V1ItP1ju3bN1KOCDY1ScDVzL/4E
	 ytwlTvLzvcUrcaHBsKy2fQIdBbE0X9z2SaUlXvbmGiNznFv9mXUP/ExF0MsOqNTfVkeJB
	 8eVxMD6HemSPGLfWg8WElg7KXbdeziAS84gkUgrfZZ3rW/REMKnOCTUPn4Y+Lr+otrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j7hBfjogEuXTnqUfyLj9zZ1m01WV2dIqmmBoK2KGXUc=;
	b=V9dqTJ9D7ArWpRbBKlsoXOmlWEoXiMYFpFzv5+7flIY08JkF6Br7SkxRnya1ZzlBlAIL
	 48K7wdizu7oi7gb5laN4/XgtL7LrogmfmEX0/npfbHAGE8JeYWM0XylHjnJACfBYQeQsf
	 t89/CrlXgHJr26OmalunL0CqCYNolcevF3iaTn2f9kkxEZBOT4hnKW3r+y+0B0WzVVzg/
	 COUoA0pyVnEqCsIoCB74lEjIgsFC3gIVKDEr609Ex30ya+Ie1H7yfYnE9MYT+UMaYhsyY
	 iUDvDtFnnKHAwstG3dskrdgnHWSDArEicJypB+Id7JBHfOutByZEiDn78Bzjc/s8FHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKygIzOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDFB606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 16:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKygIzOI
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso13126304a12.3
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 08:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228660; cv=none;
        d=google.com; s=arc-20260327;
        b=B3xu3+5iuB3YpauXKTo/u9BnownHS6UZfy1VfcH2oU4kHYflW6Z4p4NLw/IT8PNUV/
         V0/bpOX1zQiOEQDxL78AnN2mm5RO00NWFrrQbXhpFuSBCdniW37zPpP9TdSTdhCw1kM0
         Lu1e91GanTbfGu0n0gv1FItseFJktmdaEPM7VPwtln9HiHCGkppiyL0BFP+e24epb20z
         tgyy//QemB61QOQnkaNUk8odrIDS3h02N3sAzZUuWh9Sn+gGqFE61FoOJxYbR4LbbU2B
         cwmcd8F0qtKdCuKJ75a1qoAdKh6B3lFdqbocn0j9NE8SjFviEzWkoTltoDvoCwlIdP06
         cxbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=j7hBfjogEuXTnqUfyLj9zZ1m01WV2dIqmmBoK2KGXUc=;
        fh=gN+lNWAhL9J65whyfQYU3yRR039KRgG/wYa1E2HlkD4=;
        b=Es6458BmNizCDjODwyemUUlXWIZNNS+X56FoxFKAji/eHSDyinZ83QBUqS2FX3E0br
         xDQeaTPCvqH/ESPuphgL/6dqyYq5iCJmWECen1PWh7iYXD7/erkGF7wBHD8C7cSuucl2
         3rtrC0zeVmHgs31g3CaOH690KKCwWCZQ0mF3iht/WZRsxfpLbTDrCw1nzJWU9GsnBquB
         G86hO3fPj8wwi7rPAZPQP45rtqePVDoR19ub/WJ916q+8Mfqm9M6wzwaydE54ZcBRkvS
         5zQDW0Bp0DEWIHJgfiswCDhbYRQfWW4JiClvm9ISjWjszITUu5dLUS68HOL7BOmXo1Ul
         Rbgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796228660; x=1796833460; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7hBfjogEuXTnqUfyLj9zZ1m01WV2dIqmmBoK2KGXUc=;
        b=VKygIzOI0eDOp9bjedMrq4Z0Xs6ri2iqNS1eUQhbj88g0tkoihWqlwpgZCo107I/m0
         z5+FINVCS5J9bJiEGfXKfChI2mhUAhYZu2R8ZS9/FewltwKMTeSyho+BnmL1k3UFjH1u
         TAcs2QGF/32Zuuz7LaZgI6ZiMLaaAAtXWnWHKqAPsApAgXmnQP1b+e+YYmXxZM2np2IZ
         dt8Ac7/HMIkSMBJvWjBqoDYQ67F5SXxji/yy7m9JfpNaYSEGp8CHJViL8i0rZyilBXmz
         diWcMaHK+DDMD9/NU+WOwBwhLyG5DxBAPbJPStM3m9zKmn/KF65cM8tuqpMPzQg4h0vk
         +D8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228660; x=1796833460;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j7hBfjogEuXTnqUfyLj9zZ1m01WV2dIqmmBoK2KGXUc=;
        b=C0GW0bIudjJ030jxjIX3sX8/00SzfPYXqYktPCN6oWRpf/+BCFqOP6luo58l20xQnF
         qvRf4mmnsSmKtU40DfyG8E1fyK5txeAPfJEKlqO6CowdFsec0iijzDGhtyByiWy1OAFe
         XnVqcj7r/FD0t90gZ8+gh+9eZqA5kxrLk04VtMMltcTzeT5xqgNfWfYeVX/geJzIxFx4
         A+jW8A3CRQe49nx8DXqqdj+qxfHCVqU6y1/i9uxtjyO5y8vhaBKIBaR1EAx+Ln/AGh4F
         BRFWP1NUQpseITGKcLsJfb0cddwxbCRkfRKTnc/crrSN990tFop+vaGqlRd6QKLFxMPw
         49fw==
X-Forwarded-Encrypted: i=1; AL+hErEM7ATwNqD9FnJ38JjqnaaDh1uBCohgJiE7nF33fw+gTNdj0Uk7BU78cd85AtEazAjEcRg0lgn1Kuw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A/3NL27wMnC1iMXGoF5bG//CWAkflluLTQacXRUwVPKx3S5Qo
	P6nnQlbX9+z/b3Fofl17yS1tyCV/nhGloDSVhusU+FilbU+NWHGVMHqIU77zVhBTukKNf38mt/S
	nfOuD7umEZAewBSNvyCcv+mq5Da5qeX0=
X-Gm-Gg: AZFdTZe6n9UKRrWU8McvgexhGE+b9jQ9QRFvVhlWA1eIVjjpcVSIVT+wQ6hzokGVx/G
	MCOipnwyJl69yMQYefG8n3ezB0lP8xsPGsnfRzgj0U/KNfiN6Y2mRKpTz8vzWzsZsxVSNdITBZS
	SyH3RTW8e2DQHKw0sSFDGxQdkbsTK+XuFiMF5EoI2q4+gvrfs+bj1a6vJATh+WJeOMP1TlbAF49
	f1OHIZkjnc3Vz3QVg3oBFtaYg6XIqYGhfGVooW4XzP09CmElzAWURHGt+kfyIIahu844u/5ld1g
	M10d4Ljp6tYdNPOI8kVuOH9FA6UM4MubmUrf996J0I3ApKUtE1mtz9n3hVGW6rYqJWsoqF3ime+
	pwxTRq51pcLOM7NQO0+cM7EnZ4BwPV7e0S4t18q9IqwlvicNq1xHWT+piBU3deNoCRgy9
X-Received: by 2002:a05:6402:360d:b0:6bb:b38b:5295 with SMTP id
 4fb4d7f45d1cf-6bbb38b5458mr8996707a12.11.1796228659316; Wed, 02 Dec 2026
 08:24:19 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 08:24:18 -0800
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
In-Reply-To: <20261202102324.GA1056513@thinkpad>
References: <CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com>
 <20261126064837.GK191152@black.igk.intel.com> <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>
 <20261130063324.GG953667@black.igk.intel.com> <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
 <CAHRsBfbuFpGKgvWpbZ2Mq=ZqK3uiKCuA_1-d6uRkk0F5AjLuxA@mail.gmail.com>
 <aw9EXuqWwJitZ8Ku@wunner.de> <CAHRsBfa7kHpw0Xqujg+uqWk4OsQWVEjUt+zog_n2pFiSn2gN6A@mail.gmail.com>
 <20261202102324.GA1056513@thinkpad>
Date: Wed, 2 Dec 2026 08:24:18 -0800
X-Gm-Features: Aa3M54p7jmysqqfZOPqsyE3AsxcLQk5RgfuL4Xyw_H5ebKg0MbgzXrJ_n0EJmJw
Message-ID: <CAHRsBfZmvmaiYvQvL8mX3QekZqjRBRk5ax6g=3kGYnoeOdNitw@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: westeri@kernel.org
Cc: lukas@wunner.de, superm1@kernel.org, mika.westerberg@linux.intel.com, 
	linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-pm@vger.kernel.org, bhelgaas@google.com, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com, Alexander.Kovacs@amd.com
Content-Type: text/plain; charset="UTF-8"

Hi Mika, Lukas, Mario,

On Wed, Dec 02, 2026 at 12:23:24PM +0200, Mika Westerberg wrote:
> It should really wake up when the PCIE tunnel is established (through
> PME). As long as the root port/downstream port is marked with ACPI _DSD
> HotPlugSupportInD3, and I think this is requirement for the TB/USB4
> tunneled PCIe ports.

Following up on that, I just ran a D3hot vs D3cold PME test on stock
7.3.6-arch1-2 (local workaround disabled, dyndbg enabled for pci.c,
pci-acpi.c, pciehp_hpc.c, and thunderbolt) by setting d3cold_allowed=0
on 0000:00:01.1 (leaving NHI0 0000:c6:00.5 and XHC3 0000:c6:00.3 at
default d3cold_allowed=1).

The result nails down exactly what is happening in hardware:

Baseline while dock was unplugged (~25 s):
- 0000:00:01.1: power_state=D3hot (d3cold_allowed=0), wakeup_active_count=0
- 0000:c6:00.5 (NHI0) & 0000:c6:00.3 (XHC3): power_state=D3cold
- 0000:01:00.0: absent
- gpe1A: 0 (EN enabled unmasked)
- IRQ 33 (IR-PCI-MSI-0000:00:01.1, PCIe PME, pciehp): 0
- IRQ 40 (IR-PCI-MSI-0000:00:08.3, PCIe PME, bridge above NHI0/XHC3, D0): 3

Timeline during unplug and replug with 0000:00:01.1 in D3hot:
  [4928.138621] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): deactivating
  [4928.934057] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [4928.946891] pcieport 0000:00:01.1: pciehp: Slot(0): Card not present
  [4929.073829] pcieport 0000:00:01.1: PME# enabled
  [4929.085065] pcieport 0000:00:01.1: power state changed by ACPI to D3hot
  ... (NHI0 enters D3cold at 4965.305) ...
  -- replug --
  [4987.811050] thunderbolt 0000:c6:00.5: power state changed by ACPI to D0
  [4989.690086] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [4990.980962] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [4990.982240] thunderbolt 0000:c6:00.5: PCIe Up path activation complete
  [4991.398188] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [4991.410638] pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  [4991.410685] pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  [4991.534262] pci 0000:01:00.0: [8086:0b26] ... PCIe Switch Upstream Port
  [4991.541059] pci 0000:60:00.0: [8086:5502] ... (igc / enp96s0 UP)

In D3hot, 0000:00:01.1 DID wake up automatically (+796 ms after unplug,
+416 ms after PCIe tunnel activation) and cleanly enumerated the dock!

HOWEVER, look at the counters and lspci -vvnn -s 00:01.1 right after:
- IRQ 33 (IR-PCI-MSI-0000:00:01.1, PCIe PME, pciehp): STILL 0
- gpe1A: STILL 0
- IRQ 40 (IR-PCI-MSI-0000:00:08.3, in D0): 3 -> 6 (+3, waking NHI0/XHC3)
- 0000:00:01.1/power/wakeup_active_count: 0 -> 2
  (wakeup_last_time_ms=4991501, i.e. 4991.398 s + 103 ms from
  pci_wakeup_event()'s 100 ms wakeup timer)
- lspci -vvnn -s 00:01.1 (while active in D0 right after replug):
    Capabilities: [50] Power Management version 3
        Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA
PME(D0+,D1-,D2-,D3hot+,D3cold+)
        Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME-
    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna+ CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
    Capabilities: [a0] MSI: Enable+ Count=1/1 Maskable- 64bit+
        Address: 00000000fee00000  Data: 0000

Putting all of this together:

1. 0000:00:01.1 (1022:150a, ReqID 0009) DOES assert PME internally in
   hardware when the USB4 PCIe tunnel goes down/up in D3 -- both
   PMCSR.PME_Status and RootSta (PME ReqID 0009, PMEStatus+ PMEPending+)
   are set by hardware.

2. Yet NO wake interrupt is ever delivered while 0000:00:01.1 is in D3
   (D3hot or D3cold):
   - Native PCIe PME MSI (IRQ 33) stays at 0 despite RootCtl PMEIntEna+
     and MSI Enable+ (in D0, IRQ 33 works normally for both pciehp and
     PCIe PME).
   - ACPI GPE 0x1A (_PRW = {0x1A, 0x04}) stays at 0.
   - PM1_STS[PCIEXP_WAKE_STS] stays at 0 (tested earlier with Mario's
     patch + FADT bit 14 bypass).
   (By contrast, NHI0 and XHC3 wake cleanly from D3cold without gpe1A
   because their parent bridge 0000:00:08.3 stays in D0 and delivers
   native PME MSI on IRQ 40.)

3. In D3hot, the ONLY thing that woke 0000:00:01.1 was Linux's 1000 ms
   software poller pci_pme_list_scan() reading PMCSR.PME_Status.
   - In default D3cold, pci_pme_list_scan() explicitly skips PCI_D3cold
     (drivers/pci/pci.c:2430), so 0000:00:01.1 stays asleep forever
     until s2idle triggers the mid-suspend pciehp hang.
   - Even in D3hot, the first unrelated GPE 0x1A event (e.g. from XHC3
     at boot) executes \_GPE._L1A -> Notify(\_SB.PCI0.GPP0, 0x02) ->
     pci_acpi_wake_dev(), which clears 0000:00:01.1->pme_poll = false
     (drivers/pci/pci-acpi.c:851), killing the fallback poller too.

4. Side note: because IRQ 33 never fired and pcie_pme has no
   runtime_resume handler, RootSta stays stuck with PMEStatus+
   PMEPending+ (ReqID 0009) even after the port returns to D0.

So on AMD Strix Point (1022:150a, BIOS UM5606WA.321, FADT PCIEXP_WAK=0),
the Root Port advertises HotPlugSupportInD3=1 and generates PME_Status
internally, but no interrupt/GPE/PM1 wake path can deliver that PME out
of D3.

Mario / Alexander / Lukas / Mika: does this point to a missing AMD
platform/ACPI wake routing path for 1022:150a in D3, or should Linux
quirk D3 off on this Root Port (e.g., when FADT PCIEXP_WAK is clear /
on Strix Point 1022:150a) in addition to preventing pciehp hot-add
during pci_pm_suspend()?

Thanks,
Marco
