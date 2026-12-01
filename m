Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161979;
	b=tcfhIEeAqcNtRlujfSSsCDqFO6613dN6uWCTRDSdq6Wb8xMyxIWU6RqMWWS55bsLDfAj
	 g9hY2mC+UMFei+7lD1KpRhZQOM3wg2eFKd4uVQFZYnuP7OLTScHccoI8soqPMBJ3RZuGd
	 pqwBVcd2/jG02U8mcLksIoDX1uiiLo9SPnh9QiQhuyR8R3WH+/eYWS35gRQQq6n9F44Mj
	 YqL4K8oswNVKjznQlf2ejNS2rKqhfmVAA0w3Gy3G0la5Pjl42CMdO7Ia6dC34MRfeQ7CT
	 GMM3k+ylYs3JA9SQ607vNmkaa1a79R406xlf1mF3oFu2QlrF80xT+eVUmDcM3nj9AMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
	b=ynyCFlPH9e9NjD6cB1nSljJYhGS9cIFPNZ/Vn9U06gel+HwWa1mFyYvKXRtGeYuB/wlh
	 x/oERdys6QlAbmdqHzyf5zV3X9KMhuDi/2QyJuC7uqsPihdBGjKdM1LGmjjaQezTlRaoC
	 taDoaf3BUz+e1qF2X4RJVERruLBZicYVG5vSg93bJmolNPGN7+VTJAeQUDapiQlQEtx9V
	 mpcDicUwrK2eIdqFbDQZgee7ysFjdN2gcd8FZA1sb2n/t3KzZ96pY/a6J+UI7hmNgsKEa
	 zKj9ubsyGVycd3j5yg0EC4HIPXmhbNRmpGXhdO1rVq4xfL3GKkEg8j1dgUoBllIAQqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzgw0SaE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBDD606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 21:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzgw0SaE
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1258747a12.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 13:52:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161977; cv=none;
        d=google.com; s=arc-20260327;
        b=jnEFOoCSG0a2zNq+Aw+MNU8EzPon2abfWHs1KfgPSMDXApsXgyTANyapAg4MZm1lhE
         kRNikI+1Z/OcFrfKWUKJn47hxUPf8NNYuXL7M2TtvVGB8sdVcG/aMR3BC+lIWk3SvSvY
         h069zlSsFCVkfc+33quUPMECmcUU3ppEKpB/kPf2PztPcFRETpWQRmDzNIs4K10VkytX
         EzT1V7xXBJ3s7wW69Nl+6nU0uRe2zae6i8xnc07+ys9wE+vF928tzk4sWnjtkvP+jwh7
         5AGbGRfxPrX9XCtXXOlcvhNnuTEPswDzAtShExH3+zEBzy//KWq9g9hx95WnlJRBWwOP
         gsdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
        fh=TZ5+NOdkxbJTW+efHud/uW8sIuHUSUUNkbTrh/ZHhEk=;
        b=Hqalc6QtmdTe+HBMekXMDedxnlJOFrS2k5oBhZsqiW1/F1APoEorIsKloaXYe61bW8
         Jfs5kxKqFHL+uIGAxq4VD9QOMajTlJhsMgH4dDKmER49womsvgugHKdPG9yEsdkDVrsS
         Z5+FgAGc/QTpkEL56eMVX0nE8KuxMhMHvS9Oic31qqFRy3tZcmr9CcoDYltbX3/jCLuL
         C6EL+vByU2PTBAAwSrru4VjAwTriDYO7eBIAqAUwM/SvDWlrohgyUWIMGgAprIvYZmq4
         9HL70vkdpvyMfu5WhM9XQSY1fBGleySoOeQLRtjt1lLtjGWd3b1LMOICD484o5MhbcXe
         33Fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161977; x=1796766777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
        b=Nzgw0SaEe5ik9X9ohEdrLeDE+x7buJ+fdJp4teH2tJMlnvlBjQNWdM5xGwyB0nGhKf
         Hs0KY0OIbS3u/SAfJQUrxejj6TulrTPDKFwmh5jbLVictLmf6ZbFLi4dWdGdI+JLbizU
         24WMemzOCv9BQYycqG5ae6Abxf/OhHtR7Pp/g01UIig28eF7Jyh8lBYpKW2EpgLudTZU
         wfiminuepSEEEoOS9xuhzUW07uLlwIcf8UsT4MqJlgZxgQhPtWz0vYAE3mLrTTThCW+E
         dz4xF6ZdGjc2gveVplCjLpT8q8F/5z+ZAeuEA8PiJYG4V6dUTDQzQ9EBP4nBRb7JrCUB
         yU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161977; x=1796766777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
        b=BG5R4+9rsArw+soN9QGIgBmBPfswOZMudB0v1yFui3nGtrHeDZg4axnzPgMRrI7vDj
         LV+j1KAXW5sD6ZyTKn1EO+YO240HIM9YNkjavXoBP8A37lKRfGLlnffpD1BkDZiRpGb+
         BoCECMyHLYKayssNRMyda0OFckQjZsd4JUbc7CxJrft3nzdsWyYiCgw5/y1Zeeat13/K
         TlP3SachXnR2nXTQPkxLtlOS9iIDMNIb3a+R0aLABvZxrfh48JszfWnQPukB4s422TGK
         BZBVJg4DwEI0qc7lXW6LpU/bl1XBRh0K2x5VJolv+5rSVZBxJM5BOMlk28Rp9kJLE4Q8
         3s6Q==
X-Forwarded-Encrypted: i=1; AL+hErH7Wbj3tGx+phB6U3utyO6BsLocu3otYwH9AL818XPxRYY2vcewj9mZx9RIxdHGGKpXUGG+rxX06qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9skuE99iV9LLOHWozm3Noa6V8UdLFKNftKLsf4tRVCal5rjJYX
	biiRXvZwBWOWNwscXj9Xp5vAzAbFFRtYIICdee95Js7la6mFho4SZwIjXB2MKgyp2RdSIjhwBd5
	rSra7g6ZH9D+9KVrBRPq/s/B8uEJ4tWc=
X-Gm-Gg: AZFdTZdjXkfwZY353WTU68ODMH3CL3N3PFwmjYAvB68cYVlTZlDa3i9lFJfzofS63w0
	4P1FHhVpyrKcLT0MEfhKX3z0vdFFqNPLFeH7XZn1cgt1DaeyRXoNpDvZkjQJXy23IozJS/tlpel
	gLG5Bf2HXTc25v3Tm4LhF/62ZmvOREWjB150hbCrjkn7CiMuxT+kgyyU9Bwu9Y6DoSlHDWc5khb
	aNPjgSSQEue2mCfIZBAi37algo5689AohQZHxU7L1urx4DNB0LKRwPcZUR0vHIbvVifGc+k5aYz
	plxpL8WyWLeeIUw8j2YUfSrWxRGvRDCGsAy0xmnRj/CbMbObQeqmck8PonDWuvKpyM5vnEyw8hW
	QpfZIlArVBEHeSJxBsm4lfwT0th0eVPATsVulS1aaVvspxdFwmh/5G+UF33h8r2Z/L6doAQ==
X-Received: by 2002:a05:6402:5411:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6ba37ec7ca1mr28699721a12.38.1796161976826; Tue, 01 Dec 2026
 13:52:56 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com>
 <20261126064837.GK191152@black.igk.intel.com> <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>
 <20261130063324.GG953667@black.igk.intel.com> <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
In-Reply-To: <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
From: Marco Sousa <marcomsousa@gmail.com>
Date: Tue, 1 Dec 2026 22:52:45 +0100
X-Gm-Features: Aa3M54qabnhh33_xPnVi_SA9KJwH2jRdJXkLqwUL5wVR0NePC0NvDdb7TZch7uU
Message-ID: <CAHRsBfbuFpGKgvWpbZ2Mq=ZqK3uiKCuA_1-d6uRkk0F5AjLuxA@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: Mario Limonciello <superm1@kernel.org>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, westeri@kernel.org, 
	bhelgaas@google.com, lukas@wunner.de, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

On Mon, Nov 30, 2026 at 05:23:14PM -0600, Mario Limonciello wrote:
> So in talking to Shyam offline and looking at some tickets the wake
> sequence should be coming through PCIEXP_WAKE_STS which AFAICT we are
> not using.
>
> - ACPICA's fixed-event table has five entries and bit 14 is not one of
> them, so acpi_ev_fixed_event_detect() ignores it. An SCI raised from it
> is reported unhandled.
> - The bit is only cleared in acpi_hw_clear_acpi_status() on S3
> transitions. Nothing touches it in S0 or s2idle.
> - acpi_s2idle_wake() validates wakeups with
> acpi_any_fixed_event_status_set(), which also ignores it, so a PCIe wake
> delivered this way during s2idle is treated as spurious.
>
> Can you please try this attached patch with dyndbg=3D"file
> drivers/pci/pci-acpi.c +p" in place?

Thank you for putting this patch together so quickly!

I applied it on top of 7.3.6-arch1 and tested a clean cold boot with the
HP Thunderbolt Dock G4 attached, my local userspace workaround disabled,
and pci_acpi.dyndbg=3D+p + thunderbolt.dyndbg=3D+p active (verified =3Dp in
/proc/dynamic_debug/control).

Two findings from the test:

1. FADT bit 14 (ACPI_FADT_PCI_EXPRESS_WAKE) is 0 on ASUS BIOS UM5606WA.321:
   In my acpidump FACP/FADT:
     Flags: 0x002085BD -> PCIEXP_WAK Bits Supported (V4) : 0
   So as-written, pci_acpi_pciexp_wake_init() would return early at
   `if (!(acpi_gbl_FADT.flags & ACPI_FADT_PCI_EXPRESS_WAKE)) return 0;`.

   To still test whether hardware raises PCIEXP_WAKE_STS anyway, I
   bypassed that FADT check for this test build and logged initial PM1
   bits at init + entry into pci_acpi_pciexp_wake_work_fn():
     [ 1.776092] PCI/ACPI: FADT flags=3D0x2085bd (PCI_EXPRESS_WAKE=3D0),
init PCIEXP_WAKE_STS=3D0 DIS=3D0
     [ 1.776096] PCI/ACPI: FADT PCI_EXPRESS_WAKE=3D0; installing handler
anyway for test

2. Even with the handler installed and PCIEXP_WAKE_DIS=3D0, PCIEXP_WAKE_STS
   never fired on PCIe tunnel activation, and 0000:00:01.1 stayed in D3cold=
:

     [ 6.279613] thunderbolt 0000:c6:00.5: created link from 0000:00:01.1
     [ 6.289707] thunderbolt 0000:c6:00.5: 0: resetting
     [ 6.289763] pcieport 0000:00:01.1: pciehp: Slot(0): Link Down
     [ 6.289847] pcieport 0000:00:01.1: pciehp: Slot(0): Card not present
     [ 6.321349] pcieport 0000:00:01.1: power state changed by ACPI to D3co=
ld
     ...
     [ 9.615016] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
     [ 9.617022] xhci_hcd 0000:c6:00.4: power state changed by ACPI to D0
     [ 9.617168] pcieport 0000:00:01.1: power state changed by ACPI to D0
     [ 9.618007] pcieport 0000:00:01.2: power state changed by ACPI to D0
     [ 9.643022] xhci_hcd 0000:c6:00.4: power state changed by ACPI to D3co=
ld
     [ 9.768020] pcieport 0000:00:01.2: power state changed by ACPI to D3co=
ld
     [ 9.769013] pcieport 0000:00:01.1: power state changed by ACPI to D3co=
ld
     ...
     [10.688216] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
     [10.689508] thunderbolt 0000:c6:00.5: PCIe Down path activation comple=
te
     [10.690798] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

   Notably:
   - At 9.615 s, GPE 0x1A (\_GPE._L1A) DID fire once (gpe1A counter =3D 1)
     when the dock's USB2 hub woke xhci_hcd 0000:c6:00.3 (XHC3), briefly
     waking 0000:00:01.1 to D0 (9.617 s) and back to D3cold (9.769 s) =E2=
=80=94
     about 1 second BEFORE tb_tunnel_pci() activated 0:5 <-> 2:9 (PCI).
   - At 10.688-10.690 s when 0:5 <-> 2:9 (PCI) activated:
     * Zero calls to pci_acpi_pciexp_wake_work_fn() / no PCIEXP_WAKE_STS SC=
I.
     * gpe1A stayed at 1 (did not fire again).
     * IRQ 33 (0000:00:01.1 PCIe PME, pciehp) stayed at 1 (from 6.289 s).
     * /sys/bus/pci/devices/0000:00:01.1/power_state remained D3cold,
       0000:01:00.0 did not enumerate, and igc (enp96s0) remained absent.
   - Counters after boot:
       sci: 62, sci_not: 4, gpe1A: 1 (EN enabled unmasked), gpe10: 61

I attached the full sanitized boot log to Bug 222327 as well.

I have the test kernel build tree ready here, so I can quickly rebuild
and test any follow-up debug print (e.g. polling PM1_STS / 0000:00:01.1
PMCSR/PME or GPE/FCH registers) or v2 patch!

Thanks,
Marco
