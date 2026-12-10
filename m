Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931985;
	b=l0WYR9WaaCOlTUaAFz+yPcrcBspHLi5/CtAMyvDprfr+3DJqDzdlEmPy4yY7BrM1OWgu
	 V8IZFYrDRWocUbj0bXeuScR9SniVVmYcDxfY+BsGxFm4rvRxSc3os6QUh8gOX59v4LSSq
	 D7NVnq75QbpeFghNznG2+F8TpMqIhZyQqalg6skQop+UTi9VzszWomLULarqrR2iZGjPG
	 VTPiY3sTwZSyhSnIccLu2bIHxTGsjgpTucKjZB7g80b49BPJQ8CTIteOkBa33xCYdnoqv
	 GNSOc02ZTOSORcs9fL6fN4jOB5w3oNdWq8J73UJnseH8brJH1y9jC0i2QSRPBqFb7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
	b=vxLCtlklVr0saDDhBhLMDCm53xuFUaQBC8gD1YvcPJByydBKn6tlz7KtXCk8ojFDd+tw
	 YrtLxWcUgEyFFGq+6Wa6Y0y1e2Lg4Z5PSjkCbDNpt0lsuB1+0VI0ykwJNw6iRyRaARY+2
	 xwh8Srw6TSo/NQR1YSzfQYqqkvNCNUSZoGFVeL5OGdYospLOPIddel1Gz/+KMMi3gB5wJ
	 smxrEWGNmOV0mVxSef//BOLcR/FJlOf2wueVJZc8Ao8enCQJ9iR1zOPeOuO7ygswuZwHV
	 4GWw/7i11XV/Sk7/jEbg1YTDyp0gjgmI9ncSo4qtSVt/+oi3uKeXQC+1GVrnbGgYHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFxEJGCf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75148606A325
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75148606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFxEJGCf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso84405f8f.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 11:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931984; x=1797536784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
        b=KFxEJGCfJl7nJbskXvs+YF+dlkGDbAYbF/AYWsqouir3ORjdCRMfFoUmmSAH6ugBdE
         IYKWCK/NYm6paASYfc4/q2Z3IEZTbBGv760WIkELUXJ0avHuKMST+QTKk31bkX27Emc3
         ypZz+gzYlF/DFxGJ/7xQg8PzGHIVARK1pNv72++b21fizOH1lKUepkvLxkYGxwsd77Xa
         IBTt1wlKSyZDDLHmXlwpkO7ACy7reLDj6gsbs9SPGiautxeAIW1TZnLA0Sin0o4XH4FK
         NrG6WmjR4wjzNmLsg30zXkIZxr4ZCIAqYfvtO1TcUka3bX0c6SN+8zVGaf4co6CiNJr4
         HheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931984; x=1797536784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
        b=e6p81Ws6aXcIps5aQDXREWayS9JA8l/fCTcXNPlHxEtnZo+LiOtX6l0N0Epzj0DtRv
         ewb7whQnrnEeqT9KlzrGJJxE0/McwbDYLyM37ibKSXE74CvBBtSpo0994Kttp4FLgUH0
         nz2iDaxEyY5s9zgIvNmGe1dtZrqT30DEqSLbyizikMwVJDQERHW9iP7p3rr9pKKcZwyl
         L29P4q8Kr66cgIeQGDpQYlKlQDG13YhFdFmF6+cq2bJgF6QeIhDRzZb67uwNZmJ3Oty7
         seUjWqBazHO8iqqYvf+e8pOJACej1+48YaMsfk9qC8E2iCj/BELAAV8A5bW4Vw/ghOEU
         HiSQ==
X-Forwarded-Encrypted: i=1; AL+hErHN+D8ZvE5Bbh8xcSzG+om21N9p8EuBonUlgOZqHPUZ46Ewcv9QZcPDIG+T+9aP/l3emiIKBdf6AIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtO2SAOqf3ihcBQkVSEBOLTn/ZLL+Bk52vU9YgUZC9pYcHNW9l
	+Ont+dpl1pumnMNSI+WQIVViEf7ZUdB4JZ3/HwC9ho6rbcljOfu/RagE
X-Gm-Gg: AZFdTZfxiKBwVeX4zWqixzrSq3xntawTVSVtu53TuXvXbeeo3zLuR17pYos5ti04h26
	Or8hsOZqsaqwZ+By9QcQAKvPAacgAPTs1aG1q8gBdAvQC43oVQ64+3FnbhNMrmvFmWCnF3fYsK6
	Asbksn8zVhP2X3W22Z9KOH96cYyLbTbk/ysUO4JxWb7p6AUrxTzkkjMXLBfWmx8unLXzQNv6x0p
	Z2AuKuL4OKwOQ4eLktq7W/sw3faDDF3zw6XIBfTvhQGcu8FYT6hW6PisSVSvZp99vXNSUyLxzTq
	s3ARuutItEjHlkq+LeBHAO/RKYPIfklSAmc4MwG1InktyZA9UyM0r36OTwPX2ttRYMFgBLxcm+F
	nsnbCBGmmY4zApJmevcu2nltdir6PabwwrubHyV4mqvmbpGuera7vrvOx1O+FYXbVvvMsyOJhh+
	rt9xsmUkndDBJINIPqIdhAAJC5dj6RIN9xlvnLgd1fz16FlaLFVNbb1Ed/vn6SzeNF+mjG7KBmt
	Fg4IgvJ+N9OR9YgXz+FdICPEUJOLElosr/9inQIAoCFU8lWA8AFoIOw5u/nK1k+L9Zt2GE9tr2j
	Z6R0o7q/zQRLrN28iP4X2zrRDRm7XuVwRnYdPnQexg==
X-Received: by 2002:adf:e985:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4e33fdaff4dmr337868f8f.56.1796931983720;
        Thu, 10 Dec 2026 11:46:23 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342814ff1sm374194f8f.42.2026.12.10.11.46.22
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 10 Dec 2026 11:46:23 -0800 (PST)
Date: Thu, 10 Dec 2026 20:46:23 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org,
 linux-usb@vger.kernel.org, rishabh.jain1198@gmail.com, superm1@kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261210204623.0092a2a2.michal.pecio@gmail.com>
In-Reply-To: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi,

On Wed, 9 Dec 2026 21:39:43 +0100, Philipp Plocke wrote:
> Hi,
> 
> since commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
> 
> ownership", v7.4-rc4, backported to the stable trees, e.g. 6.12.120
> 
> as 1ea683080998), "poweroff" on an AMD B550/Cezanne machine no longer
> 
> powers off: after the shutdown completes, the machine resets and
> 
> boots again, without any wake event.

Not sure what you mean by this, the whole thing looks like potentially
a spurious wakeup problem, doesn't it?

> Hardware:
> 
> - Board: ASUS TUF GAMING B550-PLUS Rev X.0x, no BMC
> 
> - BIOS: American Megatrends Inc. (AMI), version 3621, 01/13/2025
> 
> - CPU: AMD Ryzen 7 5700G (Cezanne, 8C/16T)
> 
> - xHCI controllers: PCI 01:00.0 [1022:43ee], 06:00.3 and 06:00.4
> 
> [1022:1639]
> 
> Results (headless KVM host, all guests stopped; self-built kernels
> 
> use the Debian 6.12.121 config with olddefconfig):
> 
> - v6.12.119: powers off cleanly, host stays off
> 
> - v6.12.120: resets instead of powering off, boots again
> 
> - v6.12.120 with 1ea683080998 reverted: clean power-off, 2/2 runs
> 
> - v7.4-rc6 (mainline, self-built): affected, resets
> 
> - unbinding all three xHCI controllers from xhci_hcd via sysfs
> 
> before "poweroff": clean power-off, host stays off

Isn't it enough to unbind only some (or one) of them?
Isn't it enough to disable wakeup on the affected controller(s)?

  echo disabled > /sys/bus/pci/devices/0000:xx:00.0/power/wakeup

Or do they actually need to be halted to trigger this bug?

Also, if reverting 555040535119 or its backports helps, I suppose we
could try clearing the OS_OWNED bit in xhci_shutdown() - see below. 

Regards,
Michal

---

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 2bc9f71effb6..19531c2c4bd6 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -749,6 +749,8 @@ EXPORT_SYMBOL_GPL(xhci_stop);
 void xhci_shutdown(struct usb_hcd *hcd)
 {
 	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset;
 
 	if (xhci->quirks & XHCI_SPURIOUS_REBOOT)
 		usb_disable_xhci_ports(to_pci_dev(hcd->self.sysdev));
@@ -777,6 +779,17 @@ void xhci_shutdown(struct usb_hcd *hcd)
 
 	spin_unlock_irq(&xhci->lock);
 
+	ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "USBLEGSUP %08x\n", val);
+		writel(val & ~XHCI_HC_OS_OWNED, base + ext_cap_offset);
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "USBLEGSUP %08x\n", val);
+	}
+
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init,
 			"xhci_shutdown completed - status = %x",
 			readl(&xhci->op_regs->status));
