Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939103;
	b=LfN9VeMBSZGZIu1fTN/aIo3W50r1ULbtL1haAY4B+kXV7H6zcriq1pYL9Q5dgUUQn/Yn
	 VWbpfpmN/eUJHH0pOWLR4Hknv4pBzmyuRviBMTYlNdS4LzDczno+EvaeaO2YSAZtDOX9v
	 /FNjRtGDY3NMMSmgB4doI6spc3CXWPAhDUxl3iHcojeenXoFnDn1iktGPaW3/EQe7a7tJ
	 eOIXYOWhVirM4TmlLbB6dEVt21zGrrK6+dOn6LpADbKniNunyxosdXZuex4LSOJRZBmE8
	 Rrtyubbj4JRQiBZLRCjn4R1rqmlDDBBvFjdcL63WwKyQcXLXHFl23S0fYnUeaWKOi/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
	b=2ACKm6XobgknmF2x4SM4d0JH+D8IE/cfg6Ejc3rSZP6oUE4KBRpF49oDZqX1P7BlHqp0
	 62VaWkb9UZzHsc120ymBn7O27LI88MaDiDT/w9JVFV3EPXQxIPEOm9JBJPqDVE+EpS4XO
	 OKgaKRjt5gO/6M0cyKFRlwy3c1QDpEpHHyRBVBACqUm5QD3wePyS/e3MoyTCZtKljWn2G
	 QSp6FSXtlODgwz6UG/kdliDCzpoOlGj6hYrKYi76v742OLSHmWrdFbaQTkmkkI/mgrZR/
	 0FQ2xii8CGIOeX3Kiwphby6q4IP4FAbd3tR0wHksxQKbmnIRPdCY/XhmW8WsQG+xPQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUj3Q5Zu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A86606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 11:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A86606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUj3Q5Zu
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so1035237a12.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 03:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939102; cv=none;
        d=google.com; s=arc-20260327;
        b=QXBMse1KFhlMKPh56XYVAq2MO4gJUeiu3Pt70hX1SS2fBZISshWwxBY8/aPsbO93h1
         1FwhmMY+y0C6qkJ69jA4d6H/Fov+w7n3ykfNzqx3qXOGYZi1J7u1WG5Tv1malrDmvD/t
         X9pocrXHvORymt7DsRQd/QPsFTrDEUCfVCQY/g957r+l2W4g7U+PZWIPna44SEM7OTxH
         Vldav8d59iqsvE8IUji2bLlNm9YJS+FgQcQeRv33LdZ03MswT1xcPni+PyV9RQEuCCQc
         /cg0E8CCpC/wpCs55qbrY0b0IlYzbehHwDNpD63j5AuEACsMPP8oXEze8Q01AYsVEoHa
         WV9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        fh=sNe9HKZtFAlp0VimP60WK2uSULuumXqo3j6C/OBmmgo=;
        b=pZS57fwg/CAebhpOyoBmtHUDImhCl3pWMPEU5PYst8l9rjPqi224AricfQag6ztT9h
         i3i44KZ6MeJjs6fsDzO7laclAshISVe8bEXBAZj98NSR5Lenk3Np6jTP3KheAI7pXbu0
         Rwn7AMlfyQ/u9IlIzaQICdjB62EVa1qLcAk1DGQTxaSIAWyjkuN2OitVPa949fRNNAAg
         FgGPR0oHLXjr+wSiAX5WjRDNPMkh5goAeA8+qFEKniltbtfgrlgm2Z8VX1nv5eKVapbI
         erj0q5AlPgfDh4Ib6R+a5nH2JxWhjrEwfNVAH/2QnCsFa6Iohl2i2D5Fw2SuF9qnU2cy
         iq/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939102; x=1798543902; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        b=cUj3Q5ZuMB3xmMfpxHtIaOBDfOyXk6WJ/5BVepOaIo817K6JPMeXRDHyvNeh3k/twi
         tlqbwDARH18ueFfplskE9c/wG2FtaX7r2URMPVAp1tvWFSy/2Ej+zsSGxsj3nwlaf7Zj
         NTeSVxJnzem8+xwIBqjjeEHAjDR6kKnkG0JZGWZbulQl1ZQd2Vvr0TYtNw7diBCM76LU
         c0dpJ99eAt9WDSi88ZFIXfRgkqFm9rS0A2/aBzhSsno3X7paE6RA4L9mp11YVkSNA/OH
         UUEe4WWs4JVnNEpjnbuhsjBto9EVx7EW+sfM2vJh+SJotyY3luwRD8ZALtkXAtDO1NqY
         E+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939102; x=1798543902;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        b=F9kmxns/yahdgH7nsUWLZHq4hLQUZLo8Xo4L0huCCGmEpazqT7FCm1clpy/QP/LlBp
         ENb4eVzgPNDsn19sZfmDRfsQQzLpqBmaotc4Q1uO5rItu5sZHMoxlQj6CW3HA7oYGzzX
         uNJkSV0csovpOBkUyRpb/XqVkkb+JDErTfA7Jl0qjfH7baWyY5e0kNeqAc21yRs9IRgZ
         PaYMaw3MdLgwFQig8MA7qnaaLao5NXq3uR2QuxzG1RhGf+7TYCP2kBenKTPCHIc5sDA1
         Wni8oHst0Kh+XSCZUWm9N9ClN/f/pMPGoeE6tbCe1w3tPNXQFDp6gJY8fCmjRlgZfpf2
         VL5g==
X-Forwarded-Encrypted: i=1; AL+hErEXZxvVc2iacg20+4TLzEI/TxE3cva8DqLlwcF5S8XeEQmNB5JO0aBco5RzY2mx4ciHAu9HdFrc9/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhNPfYHDKmJwxR+hBCpK9Z7jBxgZzsT9Kp4x/ZQjYcjjSiXFlK
	y4N9kkhurohkkHfjh0X8DzvGrrfhO9Q4LXptQyVBTxAHQ8GX9FvuR6VcLn1kSkTe7vN6S1QkQqr
	DddGbOJVBgYFgfeW2WYcrwN7wqmqDm1M=
X-Gm-Gg: AZFdTZds9UHiVfZfLpkHG+qatTmzD/1kiFPqqyAm/ORQD/S3R8cALsnJdHoMrIH4Nd5
	vniNzEOKefBrg4KnicCc35lEibE2LTmuWw6jpjbIpzMp+QggJttyqwlgrt/PGsoOkEYf1pz2yck
	sEJquI665Ej4E9RUMJF9GRuuAJCIlAXKAwZsLhSEqybt4TqbqGRPxfPui4KXkF6xTeiwga78ob+
	v5h6DJ3+NfzV4fxosDqzOgu1mCWNRrVNyBE9B8df2mPlAZW6DkUsYoKt4N8QPPjq55TnZv/Znyq
	2b4BSu6zQlnV+ljhMN+UmLswbUMjgbi0ZqJKh/kIb/N0euP8g8AKyeZ42UU0920FAP+YM+TgvOf
	2X7e1wor+9mFxJG2aoOVk7GwgKj9tJ5EpMTO/dVH0slv3Z1efSHJE4BTgaQ/JM/ZAXx3r9//3K0
	V52IOEI84bOa7I4dWN4zhCrWu8uHxPQB1F2Mr2Pfhk/Rvz/tw=
X-Received: by 2002:a05:6402:2b85:b0:6d2:303d:6dad with SMTP id
 4fb4d7f45d1cf-6d2ff301feemr1169478a12.21.1797939101420; Tue, 22 Dec 2026
 03:31:41 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 03:31:40 -0800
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
In-Reply-To: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
References: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
Date: Tue, 22 Dec 2026 03:31:40 -0800
X-Gm-Features: Aa3M54pkZtw8bpfa1hdjH2OlxXtuMBnIo3euOAHZyBMsAILV3XU5AUn0rnq2QqE
Message-ID: <CAHRsBfaCZtrPNnDrofBX2gHLiY0q2_f++_cwji5ZCTCja-7Y3w@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: jcurzone@gmail.com
Cc: superm1@kernel.org, Alexander.Kovacs@amd.com, lukas@wunner.de, 
	westeri@kernel.org, mika.westerberg@linux.intel.com, bhelgaas@google.com, 
	rafael@kernel.org, Shyam-sundar.S-k@amd.com, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Joe,

On Fri, Dec 18, 2026 at 02:13:55AM -0500, Joe Curzone wrote:
> I can reproduce a similar USB4 hotplug failure on Strix Halo
> with a standalone Ethernet adapter. The laptop remained awake
> throughout. I have not tested the s2idle hang.
>
> Hardware and software
>
> ASUS ProArt PX13, Ryzen AI Max+ 395
> BIOS HN7306EAC.314
> Debian 13.8, kernel 7.3.4+deb13-amd64
> AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02
> Wavlink USB4 10G Ethernet Adapter (0x25f, 0x342)
> Marvell 0000:03:00.0 [1d6a:04c0], atlantic
...
> Could you please include Strix Halo in the investigation and
> consider the awake hotplug failure independently of the
> suspend issue?
>
> Is there a proposed patch to test or a specific diagnostic
> trace that would help establish where the wake is lost?
>
> Please keep me on Cc, as I am not subscribed to the lists.

Thank you for this very clean reproduction on Strix Halo. This is a
great data point: it confirms that the stuck-in-D3cold root port issue
affects both Strix Point and Strix Halo ([1022:150a]), with standalone
USB4 PCIe endpoints (not just Thunderbolt docks), and breaks normal
awake hotplug independently of s2idle (the mid-s2idle pciehp hard hang
I hit is a downstream consequence of the same missed wake).

Quick recap of where the investigation stands (also tracked at
https://bugzilla.kernel.org/show_bug.cgi?id=222327):

- On my Strix Point system (ASUS UM5606WA, BIOS 321), FADT bit 14
  (PCIEXP_WAK) is 0 (Mario confirmed his Zen 5 machine also omits it),
  and testing Mario's PCIEXP_WAKE_STS patch (even with the FADT bit-14
  gate bypassed) showed PM1_STS[PCIEXP_WAKE_STS] never fired.
- In a D3hot vs D3cold test (setting d3cold_allowed=0 on 0000:00:01.1),
  the port DID wake automatically after USB4 PCIe tunnel activation and
  enumerated the downstream devices, BUT:
  - Its native PCIe PME MSI IRQ count stayed 0,
  - ACPI GPE 0x1A stayed 0,
  - wakeup_active_count incremented (woken only by Linux's 1000 ms
    pci_pme_list_scan() software poller reading PMCSR.PME_Status),
  - lspci -vvnn -s 00:01.1 immediately afterward showed:
      RootCtl: ... PMEIntEna+ ...
      RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
  So hardware IS asserting PME internally on 0000:00:01.1, but no wake
  interrupt (MSI, GPE 0x1A, or PCIEXP_WAKE_STS) ever fires while the
  root port is in D3; in default D3cold, pci_pme_list_scan() skips
  PCI_D3cold, leaving it stuck forever until something touches config
  space (like your 4-byte config read or lspci).

In the meantime, as a temporary workaround for unattended systems, a
small udev rule triggered on SUBSYSTEM=="thunderbolt",
ACTION=="add|change" that wakes 0000:00:01.1 (e.g. toggling
power/control on->auto or reading config once the USB4 router is
authorized) reliably brings up the PCIe endpoint on hotplug and also
avoids the s2idle hang.

Two quick diagnostics on your Strix Halo (BIOS HN7306EAC.314) would be
very helpful to confirm it behaves identically to Strix Point:

1. Check whether FADT PCIEXP_WAK (bit 14) is also 0 on Strix Halo, and
   which GPE/wakeup entry GPP0 uses:

     sudo cp /sys/firmware/acpi/tables/FACP /tmp/facp.dat
     iasl -d /tmp/facp.dat
     grep -iE 'Flags|PCIEXP' /tmp/facp.dsl
     grep -E 'Device|GPP0|NHI0' /proc/acpi/wakeup

2. Run the same D3hot hotplug check (no reboot needed; avoid running
   lspci until the final step):

     echo 0 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed
     # Unplug the USB4 Ethernet adapter, wait ~30-40 s, then capture:
     cat /sys/bus/pci/devices/0000:00:01.1/power_state   # expect D3hot
     cat /sys/bus/pci/devices/0000:00:01.1/power/wakeup_active_count
     grep '0000:00:01.1' /proc/interrupts
     grep -v '^ *0 ' /sys/firmware/acpi/interrupts/gpe*
     cat /sys/firmware/acpi/interrupts/gpe1A
     # Replug the adapter, wait ~10 s, re-read the 5 lines above, THEN:
     LC_ALL=C sudo lspci -vvnn -s 00:01.1 | grep -A3 -E 'Power
Management|RootCtl|MSI:'
     # Restore default:
     echo 1 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed

   (Note: if gpe1A already fired earlier in the boot for an unrelated
   device like XHC3, pci_acpi_wake_dev() may have already cleared
   0000:00:01.1->pme_poll = false, so reporting the gpe1A count before
   and after is very useful.)

Mario, Alexander, Lukas, Mika: gentle ping now that we have an
independent confirmation on Strix Halo (1022:150a rev 02) breaking
awake USB4 hotplug as well. Any update from AMD's side on 1022:150a D3
PME wake routing (or Alexander's test)? If there is a v2 patch or a
PCI quirk to test (e.g., preventing D3/D3cold on 1022:150a when FADT
PCIEXP_WAK is clear, plus guarding pciehp_runtime_resume() during
pci_pm_suspend()), both Strix Point and Strix Halo hardware are ready
to test it.

Thanks,
Marco
