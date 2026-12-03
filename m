Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323530;
	b=3xXKnYL7A6CjbBd5L14rFl0ob/fWDz9jW08wPWFrp5r4P4HW7s6t7vXYYBJ78jtMap4c
	 6ZQk5lBSISHuXHcA0uxkm4Fy4EqUZA6Nnf0xD3dbEeplrXE3n1tW7z1STQJQYtjHJ1WF6
	 +v1ftwkWcgOeA0a2ljJ37e4oWWtQVsaofwt6dMFcFIO/cHQieWxbZAKTFQqLPTCjR4cDX
	 Me5efo7NUprOlfa7eSAEXNyrlG3kk77yvxzAyWbhohdgz1ltLzV3SnvHkwaK9lm5HtSCn
	 1r/vhzsnJ0CGo7YXTSnlILW3ptslydX3jshXOkf1MxouCQXysSGpfuvsQwEsOPQAxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hw65RcX/g6esuUNZMbKp0oOzz8YwnSA9Q/NaiO+nCDw=;
	b=pkTbQy0mhE6UDU/oFDvOQVernaR45dhanUXyosY9WUxM9gs3vCKyFp/DH1+QKWD+Xn54
	 s7tkz2NLi7qI1jVgpqBemn8/s8f2JY/aI/8eVZn60vywb302xQB2K16YiNHjm12GGtJic
	 JNcsLJ4QlFNKidXAnGFDNyUsB3NuW/YYOYQILsfi2fqKG7gcNvI2i6j5XsRma8x1Fr1mD
	 yzioxw9ocizDFlNyk7TOUxxg1+JRwd6x680xuTkAbKrdke3SfI7dgkD9r0b89yp731Nie
	 kO7kroSCmGkZgqOwytI+4RHGTfLUf3Ct+lgp9sWNZzssN5auekNZE5TWinzbxSlD/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpGk0dHe;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3C6606A333
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 18:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpGk0dHe
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb606491faso449545e9.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 10:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323528; x=1796928328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hw65RcX/g6esuUNZMbKp0oOzz8YwnSA9Q/NaiO+nCDw=;
        b=RpGk0dHeKp3JcN7QOATj63Cx2SgZEWQucV7pi0tn1G+SOnEf9Px3PW5lpbwM83puW7
         MGCr7yjSdlw182UsjbaWQ8hAkm8qeG/+0vobft7wcdQKccerYXJk+42QYbCqL08wdRRl
         WE+sjOLr6+tgfW+JZKopVOqf+L2f9xmEkplC3NPgkfGeSo09lOXPiqK+JL2nJzpEINTx
         nZDrQEuJxVvkqPBBv0O/8ojZ1HRQVrzs/PGP84u7qFNkVoDBroP4LPz5YvX9UlKFlnbu
         RJwRyQkqGMBYu5CG7hRbQl1cu4Tk3/jPecOLmMlSIUxuJlt+gKUm4mtKfVJ9Gt0yDjHT
         69Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323528; x=1796928328;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hw65RcX/g6esuUNZMbKp0oOzz8YwnSA9Q/NaiO+nCDw=;
        b=PWHGgW2RTGktegddcEJQQLZ9ODwBwOgD9u3wZz6KfA6mFmD04nxrJSWkm85P4BSZSy
         UBAOHGjIUezwDuTtqSRxrUOeyiyR1pDFWJ3UG/IWR0htOoyG5yRseJws1J3Tu7puD6Q8
         eEj2E3fj0AeTSvCDrpTGASHrWEZVRz7R2GuHZoyySsMKB7NuaJb830GMkEsFNQ68I5o0
         nuWrjohAOCWR0MiJx+v14KQR5B+1sMFlOOvs2LOjlcAgBtZJEssaUZjzUM8kS9tIEAjN
         neZbCUMHGmPIezMRg7vWgXNw+pVZNuag03VuVA+0KuXbFWyRRJeVsvKtp2jkguWWnCgS
         Xxuw==
X-Gm-Message-State: APuU4Z+91NtXzsgis0kZgeygQtKnutkF8In5eBIaLubleYYy3JljKUA7
	aGMvg0FXpMIkVyepW5EFS8MW1jJ+b0wPc13FPsPKwwJ5HQxvbptCu9ZO
X-Gm-Gg: AZFdTZeuDoFxIrvK+Zr8THFqvxadtY8PzPXfH6EVmyVRdHM/MIhouoYuHAB5YOIn/sU
	8wUbKGXcJaXNWK+7gfWiXyMRs68M1hLOXbPgySlqkfHp6c2GKUKQCIDQvvrVbQyJys6jz5L7vm/
	YCeKXiZA+MvQvsizOVsh0ATcxSau2cUJ7drXx8X6RQtkQRYz9OqGmmaMp6EMaRZDFLpfwlRkjm4
	6N/wdJGPx/yi69B/pUoQ/WWm8WbH4cZUJP/s3WRvFXesPCWI8Jq9hJJmVhB6PmarIl7do4xeID+
	UU8k9BpZkrdgIDCZriLIyxZP02Q9z17kTbM3h5V59+GHnUahu5zOMi7mUt/azp35aeVtNRoyAnu
	jk0W87SiCB+61JWbTVJtN/VuTLwEdzn2SxGrpTiV8yLFJnjsKz1FsCgB6iVwD3+9UXlmTCz5iRy
	fCmlXQXDX7ktj9KCCmpTxTONFANjWFzjZzWJ5kyY+s5xRZCqs3T539sGY79lqERpsfMHfn4wLZC
	LiblyRqvP7qQnTovGD9ytllA9gTeM5VA3tJpdyXZMXoTKZkOAQyxjHQLIPyJp02cfohq/UE2Spk
	A3f0kLTKxN7V/RNHMAegFEd+3awCLXBsFtrM5w==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr833197085e9.31.1796323527942;
        Thu, 03 Dec 2026 10:45:27 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm97711325e9.5.2026.12.03.10.45.27
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 03 Dec 2026 10:45:27 -0800 (PST)
Date: Thu, 3 Dec 2026 19:45:30 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Paul Menzel <pmenzel@molgen.mpg.de>, Wen
 Xiong <wenxiong@linux.ibm.com>
Cc: linux-usb@vger.kernel.org, linux-pci@vger.kernel.org
Subject: [RFC PATCH] usb: pci-quirks: Reset stubborn xHCI controllers
Message-ID: <20261203194530.5d382b9e.michal.pecio@gmail.com>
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

TUSB7340 has been reported to get stuck and refuse to halt after
kexec; at least in one case problems turned out to begin already
in xhci_shutdown() routine before kexec. Issuing a PCI function
reset to the chip was reported to restore operation.

I obtained a PCIe card with TUSB7340 and found that problems are
not limited to kexec - ordinary reboot also triggers halt error
(seen over netconsole) if a busy device like keyboard (opened by
the kernel's VT) or a network interface (brought up) is present.
Some chips don't seem to appreciate halting mid-operation.

The issue is also triggered by my BIOS if a keyboard is connected.
The BIOS doesn't halt xHCI chips used for legacy USB support at
all (USBSTS shows EINT | PCD), and when the booting kernel tries
to halt a TUSB7340, the chip locks up as usual.

All chips also get IOMMU faults on USB port connection if I patch
quirk_usb_handoff_xhci() not to halt them after the handoff and
blacklist xhci-hcd, but faulting addresses belong to a reserved
area so that's OK, at least in my BIOS. Good luck.

All things considered, it seems that when an xHCI chip is in the
"running" state (power-on default is "halted") and it refuses to
stop, it's better to take this seriously and give it a good kick.
This allows my TUSB7340 to work even after being used by BIOS:

pci 0000:08:00.0: xHCI HW did not halt within 32000 usec status = 0x18
pci 0000:08:00.0: Function reset, status 0
pci 0000:08:00.0: quirk_usb_early_handoff+0x0/0x680 took 138097 usecs
xhci_hcd 0000:08:00.0: xHCI Host Controller

Reported-by: Paul Menzel <pmenzel@molgen.mpg.de>
Link: https://lore.kernel.org/linux-usb/fb68e15d-b8f2-42ac-aa65-0d9fedcfcdbd@molgen.mpg.de/
Reported-by: Wen Xiong <wenxiong@linux.ibm.com>
Link: https://lore.kernel.org/linux-usb/20261001222527.11742-1-wenxiong@linux.ibm.com/
Suggested-by: Wen Xiong <wenxiong@linux.ibm.com>
Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
---
 drivers/usb/host/pci-quirks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 1dbfd697a582..ba30ac74ab30 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1253,10 +1253,14 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 	timeout = handshake(op_reg_base + XHCI_STS_OFFSET, XHCI_STS_HALT, 1,
 			XHCI_MAX_HALT_USEC, 125);
 	if (timeout) {
+		int ret;
+
 		val = readl(op_reg_base + XHCI_STS_OFFSET);
 		dev_warn(&pdev->dev,
 			 "xHCI HW did not halt within %d usec status = 0x%x\n",
 			 XHCI_MAX_HALT_USEC, val);
+		ret = pci_reset_function(pdev);
+		dev_warn(&pdev->dev, "Function reset, status %d\n", ret);
 	}
 
 iounmap:
-- 
2.48.1
