Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795056;
	b=x6Ynrg1isCVX60Ve5LvNV6utHM5D1P8yLkPtowcntFs/JsYtexRkvr4IPEucJ0klxLI8
	 Pq4GBaqZrequ2jgJS8DDUsnfw/fCtzwX/zjOMHgugenM+SLpM77hd9wrzmQXQsCJSWvDP
	 pm8xmiLCbBYDYtotWmgE+NFgaJpQUVOG57B+a3VOf5oUrZz92eKmGNVRN+pkBoEO8QJ3X
	 isKr1DjjqnUAdw7y7KYEo9ao2p91k3rkO9S6v0+xnjDeaBzPP4/DZyEGyuhkrtVGolkSS
	 DrTwejAr5U4Gfyhnt0Jro+7PwS32gJ4DuvH+zzD85sJdpW+MzZRT8Q+oh+zwQn+eIdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
	b=uApNIuXI8IMsLCh5+6nttxRQpXJM5j1FgBR3MalDCX2JMJtJ/EjiVo3kndGFZ7e3/5Xr
	 eix/B+pKTICiaQDw84lM6bBDAsosPx7lr4ZEYmN7cEBIhf6Q8ebVIiIZZWjJg6zIF6y4r
	 aoV0bqf9nWJWTg2bSalO9l8TldifcbyNFOAyEhNCe1KKC4PneNI/GPNpPEnDaR3wPo2w9
	 BEKTs2+9FS65eFL8R8ck2GriqbxOcQKvKaKxei4N9ix7n9drpKmBNumvKs4+68gk+/7Ch
	 SQKCoEh+xNUjkmnN39jMavZr8/ggEBiwtEu0vbU8XlVfQ7Aa18wGRW+DGkzs9TCIReQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=Z0tI+62N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB50606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 05:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=Z0tI+62N
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so302414a91.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 21:44:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796795055; cv=none;
        d=google.com; s=arc-20260327;
        b=qolh6+xjKSMZ6OJA5jRJrbxFRTFDDy4QeOQo1AdHbtupOZBzPRpTZh1HU5tZjFBeSK
         5nmIhBoQqpx0C3XJkki7AhAmpJFmZoXrWR/9VE9yFZXH/vjgQwiRUXTxRFST1+TcuspC
         f2XMekVIgwv7J0whsNLwjz6o5T5Fi9S26hTEJvqhbzEPOOQeGQiiDyBSN5OoXsduAAgw
         vNffzPMDvhs9io1XMqlKdiCw6kCvXEI0u6t9bnoKDlkVHQT2kI3oA+ds6ij1tQ4ajs9T
         Hm5A0889iX/gaIE5uiApdiY+sE9K/cfoZ4Ygg3lz7CdUeG6npDhpme3eWfXhBMH4pKki
         ssSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
        fh=JLAriI4DeqYm9gy6glLOi5ZJqnOoRoDWrVW2ACK9enI=;
        b=BY2OzFLr+mtbjoHKsOUffLMZt+pon9VfeiH4l/lEbJo0hqkNyY/Ho9DOPCctSUWzXE
         VGhlRcke+HjA1aBMsu3gkSaSRxha0jUO9DTXQLFK7ceRCWtIpW+wU/mfJcEXAdoG5Y77
         T9+i0hp+TL6Uuess52SrlfBh3t4v3rwuiR2OQtUJuTJptHKDibUXLbIZLmSGJIc7ORvu
         sp4Cn9LOPFe418lStezHZzWmDJ+LRweweIr2GhPCl8pmx1qnpqRz7r9CW5ia9qyyFE4b
         PbroFhNReGXe0YB5D4hj2uLhwPt/NRNLK0NrVM4AtVk2az4s5rCUxMzBjkYVPgBkIbbh
         kXcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1796795055; x=1797399855; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
        b=Z0tI+62NEm+LmK1KGQ2JnFJ9P6r1oLZjz+Lml6SqxiogxnjoQPzDt7KP2eYptFqu1E
         H2hmrr26ig5rum2qiqYhZAnBvJnRRwb7XrPa4UCnR5U9TtU0l4ggg8d7YHgUPKWrqZAI
         VVnJa/jcQLYewecXPRaYSyJ0/PTKNLX7BQdP4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795055; x=1797399855;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
        b=rGEpXrMFJjstPm5I9Yu9SPt+xVuYbXOcpMyQrCnftILZ6MjvirK/I1/bW0bNduPuGQ
         7+NbNr7FuGHBuK2mKGewRiWvt3AeTvs7Xiyegx3bPA1ztXHucbbCOb052Jh69qGO4Ft1
         NB75e3jfghRTA39jPOJlwSQ8bxeoHkK3RDrtIAvufMPmjxXAuHdBZ0cMfxvovA7gL61c
         dPBp6BA0mw17uELoMJDFYAR/9EZD2+9+eD7BaXPKofrElYdX0xuAswZdDWEkWjIfKL4w
         EZ0Heikp8HMUszK64Z12pxQFS4FeZ7HATLoAV9cN1/WzDqYvyrqpTFShDQzZtte/w1eR
         Xj8w==
X-Forwarded-Encrypted: i=1; AL+hErGUkjCQMDXa2YNW4G0wAbsH1ohgFvPx00EKxU1mmhiSPzX9GEb7H5MNpkMj2l1XUqCN1aJJa0qX95o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Q2IYrShVYlwsy/1Dfq3q4pUM8Gj/2UDIhGQGzNVEeXFbq+B8
	gZwyYL4Js4L7a+rk+01H39OOw9RYJbuWbT+GMjffMV2cfR/OQTgS6xJvUKEE/73MaMrrq3eukoi
	m2faptZmBhlDCa2RtdcGOJcUBQTd6z3NbMllbMrmv
X-Gm-Gg: AZFdTZdMUHm1wGfHYyaxpiEC1eYgHx9BGb0SWWq2eyxwL0+mZSml+JUcIs1Xu1F5AfQ
	qAdZGPgJfaVeoWwVtyG7i0yvlO5fDZ4ml0WsvaCjDwdUVzrI0rifz01y9tip1HrvBjbb1E6nWNc
	UHO0VmTE74Dz+60zuA1cC4oIN+kKVkJW3uV5lmRcCUqxOXVorDVmZnT3ShjcObuUof6xsgqYmGQ
	m0ElDVtBQ848ctFQxdMMnaRJ8RdPj3Jttbbdsw9epSQzQY+oDl7JB/a84K3+1wLK+zxmDYA9P2P
	0Ow6qfJAOO1zqkO9vWtlCHjdpN8KorygoSqk4vwBJ4LFeSrWdB269qmi+4zg76mnxQIyAofH2/T
	2+egD8yOomkCJ7mK4QT0SJSrrwsEs7tlje+oJ+22+1YWkrT6UCwbvt3Ado6fwITagUKQnbZMDv4
	4JFiyZbBLuEDvSedNPxuwcAwSh8R13EkJ9U6oC+2D0KEb1Mkp0xx5ajL924Yn34sOgHfwFSnNVn
	2J+NdkKuHTcwuu/
X-Received: by 2002:a17:90b:4410:b0:3ab:5832:72af with SMTP id
 98e67ed59e1d1-3b86f6badc6mr1845394a91.32.1796795054634; Tue, 08 Dec 2026
 21:44:14 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPwbRue29D4z2R4bC9HxYM-NXWAuuH9QwGYDpEhS51j8GvoQHw@mail.gmail.com>
In-Reply-To: <CAPwbRue29D4z2R4bC9HxYM-NXWAuuH9QwGYDpEhS51j8GvoQHw@mail.gmail.com>
From: Brian Helba <brian.helba@kitware.com>
Date: Wed, 9 Dec 2026 00:43:36 -0500
X-Gm-Features: Aa3M54rkhJjoEGKEafI43u1W7k5f89sV-iS2goHg_b8w6B2MmTVsWDPpCHk-4mY
Message-ID: <CAPwbRufPfXvUzy9qzrf52Jj2gnA3X_MWesDGu0nnh9CZexFQng@mail.gmail.com>
Subject: usb-ljca: camera behind LJCA bridge gone after resume from hibernation
To: Lixu Zhang <lixu.zhang@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
	linux-media@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[Resent as plain text, sorry for the duplicate. The list servers
rejected the first copy and I'd to get it on the record.]

Hello,

The built-in camera on my Dell XPS 13 Plus 9320 (Alder Lake, BIOS
2.30.0) is gone after every resume from hibernation. The sensor is an
ov01a10 on IPU6 with IVSC; its I2C, GPIO and SPI go through the Intel
LJCA USB bridge (8086:0b63, "MCHP" / "USB Bridge", bcdDevice 10.01).
The kernel is 7.3.8-1-cachyos, a CachyOS distribution build
(Arch-based, clang). I saw the same on 7.2.x and have not tried a
vanilla build.

Every S4 resume for which I have logs has done this. A recent incident
followed a plain hibernate from a running desktop with about two
minutes in S4. Dozens of suspend-to-idle cycles never show a problem.
I did not check hibernate resumes before August, so I cannot say
whether this is a regression. A reboot brings the camera back, and I
have not tried anything short of that (no unbind/rebind, no module
reload).

To reproduce: hibernate from a desktop with a working camera and
resume. libcamera then reports "No sensor found for /dev/media1".

Here's a journal from a recent resume, with relevant lines only
(hostname removed; I think the identical timestamps are journald
catching up after the thaw):

  2026-10-29T02:07:33-04:00 kernel: usb 3-8: WARN: invalid context
state for evaluate context command.
  2026-10-29T02:07:33-04:00 kernel: usb 3-8: reset full-speed USB
device number 3 using xhci_hcd
  2026-10-29T02:07:33-04:00 kernel: usb 3-9: WARN: invalid context
state for evaluate context command.
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 1 val: 0 ret: -19
  2026-10-29T02:07:33-04:00 kernel: usb 3-9: reset full-speed USB
device number 5 using xhci_hcd
  2026-10-29T02:07:33-04:00 kernel: usb 3-10: WARN: invalid context
state for evaluate context command.
  2026-10-29T02:07:33-04:00 kernel: usb 3-10: reset full-speed USB
device number 8 using xhci_hcd
  2026-10-29T02:07:33-04:00 kernel: vsc-tp spi-INTC1094:00: wakeup
firmware failed ret: -110
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 1 val: 1 ret: -19
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 0 val: 0 ret: -19
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 0 val: 1 ret: -19
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 1 val: 1 ret: -19
  2026-10-29T02:07:34-04:00 kernel: intel_vsc intel_vsc: silicon
stepping version is 0:2
  2026-10-29T02:07:44-04:00 kernel: ivsc_csi
intel_vsc-92335fcf-3203-4472-af93-7b4453ac29da: mei-csi probed without
device fwnode!

Devices usb 3-9 and 3-10 are other internal devices; they got the same
warning and reset at that resume.

In sysfs afterwards, usb 3-8 is present and bound, and
usb_ljca.ljca-gpio.0, ljca-i2c.0, ljca-i2c.1 and ljca-spi.0 are
present and bound to gpio_ljca, i2c_ljca and spi_ljca. spi-INTC1094:00
is bound to vsc-tp. All five intel_vsc-<uuid> mei client devices have
no driver, i2c-OVTI01A0:00 has no driver, and /dev/media1 (intel-ipu6)
lists only the "Intel IPU6 ISYS Capture N" entities.

What I can see in the source (v7.3, unchanged in mainline as of
2026-12-08): usb-ljca has .suspend and .resume but no .reset_resume,
and ljca_disconnect() deletes the auxiliary devices. vsc-tp registers
the intel_vsc platform device in probe and unregisters it in remove.
mei_csi_probe() calls ipu_bridge_init() and then fails with -ENXIO and
the message above if the client device has no fwnode.
ipu_bridge_init() returns 0 at once when
ipu_bridge_check_fwnode_graph() already passes; when it does run, it
attaches the IVSC software node to the mei_csi client device present
at that time. Commit 9b5e045029d8 ("mei: vsc: Don't stop/restart mei
device during system suspend/resume") describes a re-created mei csi
client losing its software node, for the suspend case. Whether
usb-ljca really gets unbound and rebound here I have not confirmed;
the log and the sysfs state fit it.

I'm happy to test patches on the machine in question.

Regards,
Brian
