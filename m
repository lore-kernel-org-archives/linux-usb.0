Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798734341;
	b=ook6cR4vEtzvAy0YAod+DJdvIo9FIbDpl7BYsx2oZjpQRTWMM5IuIhyeWdc9ExwEuKXa
	 HbHeXljFaSUB/zbQOFeXCfmek3jjQGnsrCl1m9Vk7w0+RherYp2N85ilvPL6mf2dSz0yP
	 pQLGkboz1dugmYyCmqRyC1PRVQ1ZYkRaOK7g4PWcYV9YmA14SWCrEP+PVsbgSxZKQNgLG
	 fKXtdVcj7R7t6cNbjSoHj6b1Ymai3Crs5z+ARfgfUcDuiUw5J/jaVgbw+/A2WvH/BHrVr
	 UNM8hwaCVjB8nl9AdEmtD0gRxm8PapfdFdXbzY/ntgK4KDy3d0/rSPhLgNZpswAhtAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
	b=tV008PYsUw4RKpm4/xtsDI5TKEo4EOTrtVLB1MzaNDV21dLrMfZylNTdYhQSUrPL+rok
	 kndILnWHVT5Xj4LFTRGdaV4tNY3rqXFOgEX7ZDBhyZMzF+SKaBBZsdoiEKL61bshSIyog
	 RZueP+fcbauLSABjNkhp6lrM1IW6Jlzcuiuz09nm96h6eRae+OMob7LGoS6mdbVzgQaGv
	 ahdjPX7BMxQskiHQ4lx1E/fxYvakIlDc724ng/E/HuGtsjIdUTuh0m/u9nysqh+1YtRMb
	 enA7SRjSl35vML54acXz4B01f0IQLtZ56W5pYhcYDpKavtWwgSsPk9pTuwahXoD7xQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDlG2rnD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C85A606A687
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 16:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C85A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDlG2rnD
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5863053fbfdso4989008b6e.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 08:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798734340; cv=none;
        d=google.com; s=arc-20260327;
        b=GH4Q26loTKIAsJ92/zB0e3Jy82+kRSC9fnyOH31UVEzhER2Z9+ciCLIqZWV9eZdAN/
         dQ74c4JD7tn0Y1hNcXvv8vr8zE3LFhuJbYE7ksLqXs53HXR+sdEsI4E9MolJ3Aa1vaX3
         4uQlVAaN9sq6ytwHH1eGPmAuLPNkdCrcV/hoA/m9yAbFPq3XSZKKN42w+IevdutApSIL
         sorC9wa2NBGbS7Xutm4w4qNiXhBEVS4s4Hfv+TM7YrmNUTcCMIygdtxsr3fhxypDv/db
         DNhlpRbzuqNh2agtLIkPv3pqE6E4C0fDPUxo3wBHmkgEy1SkmUiNlGEoXLm33ZdQmtnn
         sqlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        fh=Ieb9Clg4rcY4ktSOF3brx+3SCAvUHO0mWMyraE6dMFs=;
        b=lJbbIzKTV4zafgUGie44WBfgnUTprQP/pyvaqt3TtwI5ypI/CL/y+SmaiMEJQO88Cq
         4di0/ikor8Xxh5ne7T+hbTyFSA22aYzse+zLEuLBZfrrJA2Rdnm6rHCo4L4M9Uxup2mW
         6/vGukhI1b7pnYipY+kMbgKY8jOzNG+m9zwQ/QJVoA2eucj3iAuQ6h1ndf+B1DFmU5br
         FCgnFgqrnljcvwUAf9ANzZF2Z/ezLdIkawioW1CeRTFVihyZXNbiu6qixzjnltqnmN0d
         7CS2oOu4oMLJKE7L9eX9+CaSC09VvtoNv99stC5bZmfrlQM0jrxJs4q3ywAyrKYaeKTZ
         ibNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734340; x=1799339140; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        b=kDlG2rnDJxLfTp+cjymR9lc1rNAQcFc6APV8wNavmyeGjwGrm5/ntmAAWg2ywbSeW9
         0xOfugGrqVdBi58pWc8UvC0JT/EY1laq8c0gN7cBsz1htWbTOSqmcbuXokgNfuyvMZTV
         DPknEu7ZfnvY7I9jd7RtVZAkBX56TbNwKaQS3/QRnm9KEBOtz0UqrcBGTudE3SZ1VSuv
         KoKv403TkpF7cG81sUbcHMNGWWsF6os9vllU1urxmhp0T8fxdfaRMud90NPNq49yZrSH
         j4rBviK9LwRqK0y5x8Cv1OOtKHXAeuWp6bnBcqPO76tnjYG6t5QeNXJgCeGMN9Zq0KFw
         SMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734340; x=1799339140;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        b=ihK9WXE9/Sr+C7dEtZd1hjpy40V70GiSisqiQETSyHFxTj9mwSKFdS6GdD/XG/0aac
         oA5iP2aRiiRWunAL2H4dH/Y163R5UX+SoywZ22LD1/9mdB48DLAJVcLDfdBjD76ghwCk
         YtnKu/VqDTimkvTZnI3nJUURF/Pnv32SFsrb0AMyKED5YrJAZO789YgKRPM82+yjAuyL
         yfoawbt/5QnrF6ZrXiAB+nb2Ecf7/DJItXxmsSQf7uK5fVwrjsqFvonJsCIjOnTgINoF
         NvtYV+29+Hgpcnn4q9C5iyaOoL6U2TYVtbf+QOLZlxPN2IwQAcRZM6QEif1xcW0QG9DK
         vQpA==
X-Forwarded-Encrypted: i=1; AL+hErEbgZBwgoXb5OSKJyDFu0oAawDjurYsrfJHULWVNx3FVx+HSn28RgZVq4jDW0H8fWjGpSVwPd9yvHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwjQQj14Ow3wHh+QBGdRny+Di6hD+dKBcr0DKQrsszm68LVEM1
	N7V7KYedzc5ek17CiM8aRju8FLG0B7S+oNONjZ9C69Pb5+uRYUtmM1AcZohxJccpOPxHNqLaHJK
	8wXUHIbuNSrbBendDVuUh0kLDQI6dUiMGIA==
X-Gm-Gg: AZFdTZcp7ftXHT1k0/dq6OhV5+hliVkJduwQ+62hNqZhJncVtDmU+ARy3XicG7rpmBr
	EPBwLaSTscOicLWtK1RHwExDqrqSWAHKU85kgIEk+h66Y1Farl2wom0fhjIWvxjRtd+jXn0yGHd
	HF7Q6kl48PIEkxWyLuI2tqMuC9+DZsNTz5Px1DVqmfgfEYXGM+lThgCr4FTRSTSJQ8Np65EXTzP
	6xd3uRo6eSrxNcxOP3AzXLvovqmK9HslR46X819+YLFoxk646wcFEUiRtumodn0cO9CNJ5UrhCZ
	H1Xof9f9QFk30s9lW/YiZQuuLtjGCHYDo+glgrhpkRa13lHFJFGoElOjsixlG5lhvTYZkqTpPP4
	lfkiwKDt1+8s7x7NZronbGNK1bS76BpYD7zz7NVm385IU8oN6h0Ht3baMUanrfHwi7oZ4yvKTon
	hgg4rhG7Bk9Pk=
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id
 5614622812f47-5899c7baec9mr27604953b6e.15.1798734339889; Thu, 31 Dec 2026
 08:25:39 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
 <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
 <CAJ9Dr-ROp9Dpy44==wvMUgaAOkBRSthNWpr7Q8UuHCNpFAP-Ow@mail.gmail.com> <d765801d-6872-4f86-bfc4-cedab297164f@linux.intel.com>
In-Reply-To: <d765801d-6872-4f86-bfc4-cedab297164f@linux.intel.com>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Thu, 31 Dec 2026 17:25:28 +0100
X-Gm-Features: Aa3M54pcLg7xNfvpkiQv-Rb8EKxo8MdD14YKN26fpOez_9Lqb9fc-gJlgeNjYOM
Message-ID: <CAJ9Dr-SEvjwG_Jym4b_5_G5hd8AQBdie9tiW2hBmiXtdarDR8w@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: mathias.nyman@linux.intel.com
Cc: gregkh@linuxfoundation.org, ben@decadent.org.uk, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mathias,

thanks, your questions led to a much clearer picture. In short: the
hang follows the internal Intel hub (8087:07e6) on the EHCI
controller. When that hub is enumerated the machine hangs on reboot,
when it is not enumerated it reboots fine. The quirk does not help.
Not registering the ehci-pci driver does.

Bus numbers change between boots here, so below I use the PCI
addresses: xHCI is 00:14.0, EHCI is 00:1d.0.

1) lsusb -t in the two cases

Ubuntu 6.8.0-147, CONFIG_USB_XHCI_PCI=m (reboots fine):

/: Bus 001.Port 001: Dev 001, Class=root_hub, Driver=ehci-pci/8p, 480M
/: Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/6p, 480M
|__ Port 002: Dev 002, If 0, Class=Vendor Specific Class, Driver=rt2800usb, 480M
|__ Port 004: Dev 003, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 003.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 5000M

Ubuntu 7.0.0-48, CONFIG_USB_XHCI_PCI=y (hangs):

/: Bus 001.Port 001: Dev 001, Class=root_hub, Driver=ehci-pci/8p, 480M
|__ Port 001: Dev 002, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/6p, 480M
|__ Port 002: Dev 002, If 0, Class=Vendor Specific Class, Driver=rt2800usb, 480M
|__ Port 004: Dev 003, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 003.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 5000M

The Wi-Fi card and the Genesys hub are on xHCI in both cases. The
difference is the hub on EHCI port 1, which is 8087:07e6. On 6.8 it is
missing, and the log shows this instead:

ehci-pci 0000:00:1d.0: port 1 reset error -110

EHCI is always bus 1 on 6.8. On 7.0.0-48 it varies: I have seen it as
bus 1, 2 and 3 with the same kernel. I have seen hangs with all three
(with bus 2 on this kernel, only one of the runtime hangs described in
point 4), so the bus order alone does not explain it.

2) xhci_hcd.quirks=0x2000

It does not help: 2 reboots out of 2 from 7.0.0-48 hung. The parameter
was active, the quirks value in the log changed from 0x9810 to 0xb810.

3) initcall_debug

I booted 7.0.0-48 with initcall_debug and ignore_loglevel and the
reboot hung as usual, but I have no serial console on this machine at
the moment, so I could not capture the last messages. For that reboot
I had also loaded a crash kernel and set hardlockup_panic and
softlockup_panic, but I saw no sign that it started.

4) The hub

I went through all the boots since Dec 17 that still have kernel logs
(64, several kernels, including the ones from the bisection), and
checked whether 8087:07e6 was enumerated:

not enumerated: 45 boots, 45 rebooted fine
enumerated: 19 boots, 19 ended in a hang (16 on reboot, 3 at runtime)

The 45 include the 3 boots without the EHCI driver from point 5.

The three hangs at runtime were all on 7.0.0-48, and each one froze
the machine immediately:
- unbinding ehci-pci from 00:1d.0 (the test of Dec 20)
- writing 1 to the "disable" attribute of the EHCI root hub port 1
- writing 1 to the "remove" attribute of the 8087:07e6 device

So a reboot is not needed to trigger it. Before the "remove" test both
the hub and the EHCI root hub were runtime suspended, so I cannot tell
whether it is the resume, the disconnect or the port disable that
hangs.

This also explains the hang of Dec 27 on 6.8, and I have to correct
what I wrote about the uptime. On Dec 20 I had unbound and rebound
ehci-pci on that boot as a test. After the rebind the hub was
enumerated, and it stayed there until the reboot that hung. Today the
same kernel rebooted fine after 105 hours, without the hub. It also
explains why the unbind itself worked on 6.8: the hub was not
enumerated at that point.

5) Without the EHCI driver

With initcall_blacklist=ehci_pci_init on the same 7.0.0-48 kernel, 3
reboots out of 3 worked, each in less than a minute. The Wi-Fi card
and the Genesys hub are still enumerated, as they are on xHCI.

One more detail from the logs: on 6.8 the failed resets of EHCI port 1
come before the xHCI controller is registered, while in the 7.0.0-48
boots I checked the hub is enumerated after that. So my guess is that
the port 1 reset fails when it runs before xhci-pci has started the
xHCI controller, and succeeds afterwards. I have not verified this.

Is there a debug patch you would like me to try, for example around
the port handling in ehci-hcd? I can test it on this machine.

Thanks,
Giovanni
