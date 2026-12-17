Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527455;
	b=jRWkHBQNCcOLltO+U9Zur/0+/Vum2gG9Fc9xFYvmb9yX+xy3+KsYlf3CDM/cJnWKTH6t
	 9S5zGambzCRo6FDNcoDBFreh9Gw5QGe0Ed07Jg9S+spH/lF2OpBBkCQEFF5xnBLMeAd6Y
	 GwDTrVyKeprGhPBdz7QK+v4eRXtaxLipn4KUvT5+DKRC9Bk1fD9BLcO32PySH4WgwKqXx
	 pOU20GI8SwRFHwWnY59qgq8QSr0zIHKeK/R2JvBMDtol6cc4uk7izCtYGSFWAyiIFN3kX
	 vFe0DnUIMD7L9xylRnO6Ojp+r8ZZSNDMuyBM1WaknFRsHxKYscpFwDu0k7USY8nU1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gRHX4AzwAiRE+McCG4SYaL+Tpz5nZxt3TpIJ8JCY92U=;
	b=xUza7+oTCihrYmSjOt+KB9DmJRYfQeovpbmD5f0VEf/xVxgXJnVZCvrg3+wcX2GK3JO7
	 bpn1zojw9SrTKRdJQc3u3a7R1zbUJ/7Gw7UfW9rY3PKsTqIzU7k6hqIkVVoBGPYqYtFmH
	 EQlS9iUnqWSTq24hunr2GXcdf9ELceDuoyeTcQ/FO3oTHPzJ5NnUAh/6lS/2VnhhNSLPC
	 IeRdUFnlQCzv++5o+IKPzF4xWCeHkBU0O/Nq3+bN+Vb3TTIILXEwEbbuSdnI70OWlpc8+
	 bI+jemGk96LIt/MpW1wZLViO3KQ1AIFpsPGuZl6vbVEr4UxSniCs3JH4j1/Zm/EnCcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmxsnk+m;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A27606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A27606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmxsnk+m
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso6990505e9.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527454; x=1798132254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRHX4AzwAiRE+McCG4SYaL+Tpz5nZxt3TpIJ8JCY92U=;
        b=hmxsnk+mxSxsO+3roYfTE7yJe4gZCtNAejZpRYqRjhbZYNzdf/DCo5VjExwVmE1thL
         KVoU48mIrRESKfdwWLNIPqFEH2hLUa/uKR7WO8lGmBlu9VVb5GQaswCvRmPpNsOWkwde
         4Cxhjkmv4VbRqO2KcBwDtbjiv9avKA/YiuGblrMG5UqPz746kyeNvCxjHQ7PC5tXrx85
         asZzzC2KrX7r/qaOLMcF83I7KKy3J8Z2kNtjX91XshGWx+YW15MAqj1KDvBDTv+lpK6k
         k4OfFQlFIROpuJ1eJQBidAgltPnlIX4JWTjZVAopQNxhsnFbQg2uXUXY4jdpwZeSx76p
         WOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527454; x=1798132254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRHX4AzwAiRE+McCG4SYaL+Tpz5nZxt3TpIJ8JCY92U=;
        b=d6bByfZ2FeagZ+NwtAMHNPlekTietLAhUFSCNNguk/pX71B0NH/uDN/mbpac5+F/6w
         JZK+VO2k7wxcch6ev8t5Q3NyQKNcgB/09NYdiSI/3CwgeWH72vmDON8wzjEouWp4/NB/
         rXR3FPIGBz9F7XL16tlpvsIH8O596OVZ2nxLtkkIgzxfJ4k33fR6kTuEEZs5iY9DK0vM
         /GHZBUQp+h07w7MOSiFAGzNP+h63MfeUr341BMaa6oS+oLLZVZeK1PDOwhA38c6LvlNX
         1oqqawpz3S4WSvxD3EUnfUJdWqz1VhXslXqVWK4yYMu/O482Vx0qiekQuK+S8/fBq5GQ
         8/rA==
X-Forwarded-Encrypted: i=1; AL+hErEHZU6aqdgaG8GGMzjKfyQsjScEBbOdz1TVFV6gfNSL0Sc/ShDhznxFoZVC5b55acKVoCESOJlyBVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqkyq8AUMFVEqfHiwvTh+xP1nKUlxuxKNiWvQeA2bFBE7PONLV
	Xv06U6KAudYYBCUyXToClpAzb+r1QvRNR/JDpFRzvYHEbLmxJAZjMx7C
X-Gm-Gg: AZFdTZfzYatGDblrJgfe4WWU6tdqFma2pV/mSvwkB9Lz0OvhUQX1lJp2YLKhpaaxSNG
	XzG25lRc2pY9nKQKg/HJ+dQ8tgTA8uT+gb1Ji8DwCLaiH/hoqG6KSsrVceeuj8kLCPJSsWyWCbr
	9pt/FyTtOZvH7DwrZhYlRGDqzkotrsN+a0PtD7G8ZPeFpyrr1LvUZoe6XV68wbyAyf9Ph6sjhqW
	Nvv8XOdRskED1ihFi9MafJ/P7y1kESJ/RT1gn5bLMBkwmOb8cSbCRgWL5/DNJwWk8S+MNf9MQiS
	3EaMdfzH3l5g7q3aTlNfTPRgO8vCeipFjblrGRIJI6E5zR0psKknkloA/Cz6LoBDRnv4TInw7eW
	70pceDOxzq5ZOOU3/5L9dysZWhdlE3h23yqNgQlzDeb0cyxKNg6bnCNngSjrGotbVpr5t7EM3iX
	lS/dpX4OK7ijmmj68lsvgyhGPp99JOSBEsVPmy7T487EQROWLxkXnA6Uo2GKMUT9LtVOG13Y/BW
	X3KApKe/S7Vjr7Nq02VpFVb51k7snplq1DuRsDEoGC1P77olrMWMgjtu8hrWo4KSx59k6Tp33eu
	3DwK0CqobhCASG9kZNdY1BjcD5sxGXNg44auh/pVs6gVOtP5mUN4hVUSTsQM6A==
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr38280995e9.10.1797527453775;
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Received: from foxbook (bgt136.neoplus.adsl.tpnet.pl. [83.28.83.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm2979835e9.5.2026.12.17.09.10.52
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Date: Thu, 17 Dec 2026 18:11:01 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: Mario Limonciello <superm1@kernel.org>, "Neronin, Niklas"
 <niklas.neronin@linux.intel.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>, Augusto Caringi
 <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, gregkh@linuxfoundation.org, "open list:PCI
 SUBSYSTEM" <linux-pci@vger.kernel.org>
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261217181101.62faeb4e.michal.pecio@gmail.com>
In-Reply-To: <62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
	<4e8058ec-8e92-416a-a253-22b1835f79ae@delta4.net>
	<01d8b575-51d8-4783-b5bb-27a5e40422c8@kernel.org>
	<32b7eebd-df52-42d3-9edd-c01ced6ad5ea@delta4.net>
	<45971b55-6e2f-4f9c-9abd-d3911777fa76@kernel.org>
	<b423eeb5-c8c4-4c48-806f-29b5a2a5a76d@delta4.net>
	<83d130ff-0bdb-4961-821d-5c70cf126282@linux.intel.com>
	<c915206b-8c5d-4059-9191-5e4dfc9f4c5d@delta4.net>
	<5163ddbe-9578-410f-b187-a2a4e8ee8ff2@linux.intel.com>
	<eabf6d9b-4c77-4562-909a-86bba1cc41a3@delta4.net>
	<cb2bc04d-0536-4569-86d9-7b985e87c64b@linux.intel.com>
	<20261217122801.636af6bb.michal.pecio@gmail.com>
	<600c561f-74e9-45b6-a085-4a5e372b8fb0@kernel.org>
	<62c4fc91-c104-4e30-9342-18ae4f9b916e@delta4.net>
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

On Thu, 17 Dec 2026 16:42:38 +0100, Philipp Plocke wrote:
> - Michal's idea (set OS owned in the handoff, then immediately write
>    the original USBLEGSUP byte 3 back): 2 of 2 clean power-offs, the
>    machine stayed off until woken via WOL. Reboot is normal.

In such case we could try setting the bit on suspend and clearing it
on resume, so that it is set during suspend (the only time anyone ever
needed it to be set) and then definitely clear during shutdown.

At least that's the idea - we don't know how long before shutdown the
bit needs to be cleared to avoid this bug.

And since we are only setting the bit long after SMI handlers have
been disabled, perhaps this would also avoid those boot lockups. If
anyone would like to experiment, see patch below. Revert the original
xHCI ownership patch, apply the new patch, run a few suspend to RAM
cycles, see if anything "interesting" happens.

> - Debian 6.12.122, unbind 01:00.0 from xhci_hcd, rebind after 10 s,
>    wait more than 10 minutes, then poweroff: 2 of 2 warm reboots.

What's the runtime PM state of this controller when bound and unbound?
Maybe this is somehow related to runtime PM, as Mario suggests.

  cat /sys/bus/pci/devices/0000\:01\:00.0/power/control

> Niklas' patch, shutdown output for 06:00.4 and 06:00.3, the same in
> every run:
> 
>    Before: USBLEGSUP 01000401 USBLEGCTLSTS c0000000
>    After:  USBLEGSUP 00000401 USBLEGCTLSTS 00000000

The BIOS hasn't enabled any SMIs on these chips.

> The lines for 01:00.0 never reached netconsole, the network
> interface was already shut down by then. I'll try to capture them
> from the screen in the next round.

This is easier if you run this after printing the message:

  for (int i = 0; i < 1000; i++)
      udelay(1000);

(the loop is because very long udelays don't work IME)

Regards,
Michal

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 2bc9f71effb6..26b983625b35 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1069,6 +1069,21 @@ int xhci_suspend(struct xhci_hcd *xhci, bool do_wakeup)
 				__func__);
 	}
 
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "suspend USBLEGSUP %08x\n", val);
+		if (!(val & XHCI_HC_OS_OWNED)) {
+			writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
+			val = readl(base + ext_cap_offset);
+			xhci_info(xhci, "suspend USBLEGSUP %08x\n", val);
+			xhci->suspend_os_owned = 1;
+		}
+	}
+
 	return 0;
 
 handshake_error:
@@ -1099,6 +1114,18 @@ int xhci_resume(struct xhci_hcd *xhci, bool power_lost, bool is_auto_resume)
 	if (!hcd->state)
 		return 0;
 
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset && xhci->suspend_os_owned) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "resume USBLEGSUP %08x\n", val);
+		writel(val & ~XHCI_HC_OS_OWNED, base + ext_cap_offset);
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "resume USBLEGSUP %08x\n", val);
+	}
+
 	/* Wait a bit if either of the roothubs need to settle from the
 	 * transition into bus suspend.
 	 */
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index cb5842536068..a1e6d3800089 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1673,6 +1673,7 @@ struct xhci_hcd {
 	struct timer_list	comp_mode_recovery_timer;
 	u32			port_status_u0;
 	u16			test_mode;
+	bool			suspend_os_owned;
 /* Compliance Mode Timer Triggered every 2 seconds */
 #define COMP_MODE_RCVRY_MSECS 2000
 
