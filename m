Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687620;
	b=Ihv17U4VwRbMz7dAHdBirVtDbjiJuQUwd4gyvGB9hfMrXZPGrn2N8Rrb5jcoaV+73pVv
	 +ra3icCNom+txRbQaz0P8KuxJ3pTFQF73hUe2aYzfO4MUCKnkm/tLNonEaAMTAyzq0hM9
	 xHO8wqzV8nTjNmvv7uqTbUzFrtNKVKbJotb1L18aNkRZ+q1115800TXXgiWu4hzvx3h9r
	 OOKK8DBgdqY24ZUKpH9/jLG432OGsI/mANol0llkuE3QycwmKSDiRrkvKr5WMWcZPM5m/
	 dnYCIsMUvPa1x9FqT9NOfLXsDwbtU+E/3t3/GkozYo4LpLvhW3xwUXSWm55Qcp91cUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jtUYqjefcXwzO1EqP+rCiYMPyP4xbZad55yGNWFBuMw=;
	b=MuLVv1Mn4sxT0hY71ED9fPlmPKpoK3Jn726d5pn1mc3KT2khyyfD7ZC2m9pifa2r5VFe
	 lE5k8bLeUJy2Tvf+zcXHC182l6YkQk8oySz4pcp/InSko6KgHhGI7pOCnWe61y9TKqWoL
	 7gFXVn0IFDEzvvAxXVQpCRyPrImWOt1a5S7+FUENIPaZafimJwAob00DWsvK/t7MXx5Vc
	 DpAdqakV1+vHfZEbW2hF5ipa1jaRYI0S5eey1c9yEIlfEktqpbdSW5pCwXL8CtdfueXfq
	 ghNT0wNfoBB99Z743VxIXP2bqJGoRGT+wWxWo5nvJexwDQvDhis5i8zDXmPomdE9J3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WyVm/BfP";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BB3606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 03:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyVm/BfP
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8389078b3a.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 19:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687619; x=1799292419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtUYqjefcXwzO1EqP+rCiYMPyP4xbZad55yGNWFBuMw=;
        b=WyVm/BfP3cNmhw3k/dIbj9XglAnF5BWLymCn9lLbZ7ZuodcvVNVob+FOQ71mJslNMx
         YvMUVa+vJHkWN7aRQTl5W4okfjXlSbcXXlG3ZEOCq0YfowmyLd/C8PfR816SA+s/bMZU
         hpOJuCozbYT3T2K6iS/KSuVqizCYLEzD5cxU52XiHaUD3p7Yn5e6AasIxmngzBrZImjr
         NB+OQdn59iGZaxJcMbGBRHlEr3a1iShtlHuALRPONldnumOD0Ix+H0QkweG7QjchiNCB
         pzegYzHPORMH0W3bzvzB7mK98cqInhrJPOaISIRHw/Qzu4PfoNY104zjK8lg+7IiQqCz
         Ohmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687619; x=1799292419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtUYqjefcXwzO1EqP+rCiYMPyP4xbZad55yGNWFBuMw=;
        b=f92LdlPzHTc3uEhZYRqc4U67HqhOaEsXgBG4wVKHdxY4ZYtvC71q3g9iOVs7qLObh8
         epnAQcbmRTHbQjwDQp/Hxd7Y9ZtdO98cJ9djWTOs5UD7b0jMPW4zh/5Cmh6AGvqo+QTe
         WPjTUtqSCIOx3n271uZ8HXAn+zcof6sE2EexBEUMPsAjs0581aCHnvQQrlQ6+FlsMsXq
         RwUJnXU08u6h0t18qLDj623GdXJUW4KiN3o174sziXxfmUe0RuxCBzoLuCq9E1q+q/8s
         qpvZDx1By00N2eKxUOdbJAodORtdxJijw+2fb5wp33eJ0/sYgxGEIPy64D9d70kKUDlN
         nGCw==
X-Gm-Message-State: AB4q+uEhfrBfoK9bzFn081pa2Ob26rpRlqZ1PaRmebtDm7MKxd4M5Klp
	IFyCQrEnOg2e1SNEr0wARkXP/5/xM765Zw5sQEIHq71g8tfb2pgXyFQUsinR2rhgWbYaog==
X-Gm-Gg: AZFdTZcweC6sP7Jf+i1DWJVwWiettofPTdZ+BmCjMbC8hhVK1Yy+PibJmmolSBPTTBP
	Y9wM924ggJKHJRbpyA++ukNOPd+3BywUFVSUQ9yyUuzLH+5NzVTqPBStSImw5B0RJg8P4cs/tf+
	nn3L0DtLiTpRzvfUc4PlE6WxdkziWMzHmA416XCkT/1XN5n0tQr/AACtl07BOGt6XW5AwHf8PCH
	+5UOsesroX3rWwtnXHxINyJI6guFTRpNObAh7IqdNn+WgAlxC1wuhNlAH7WgElr2FgtDYWLPQrI
	Nz7jQeobnPYMNDSpv1X+7bD0UZrhaqsEnLPCMX8zM6seLgKMVlx7xUb+DPLC6OD7nJXBPxmSpCA
	ZaxX8+bdVyGNvMBkfnUP/sjxhPO2OhFw6b52ez9cS/m0bJPHAhIqplLccSFYrKrgpUQfqKe7nFg
	E3YNbMJmEkYQUUHYp320oLoncZuD9B8zHa0zSwlvafTFpuauUuHfKp5ak93kncYd8b90FpzX8AT
	mzFsfkEJTLaD/HC3C47EX5XtARj8rOOaaJgKUJ6dlMBjU5NuUYUBbkQBL4vby/Jy8gNXNTrfZdA
	cw6yedRldVy8sCBK5BjRsM2l0fgxmL0dR9wvASRGO57moMMQTnNYtWk=
X-Received: by 2002:a17:90a:c2c5:b0:3b9:48dd:29b7 with SMTP id 98e67ed59e1d1-3bbbaeb582amr23876453a91.5.1798687619486;
        Wed, 30 Dec 2026 19:26:59 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm58878168a91.9.2026.12.30.19.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:26:58 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: khtsai@google.com,
	nkapron@google.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org
Subject: [PATCH v2] usb: gadget: u_ether: Do not read port_usb after dropping the lock
Date: Thu, 31 Dec 2026 11:26:54 +0800
Message-Id: <20261231032654.730826-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026123006-trolling-gurgle-4253@gregkh>
References: <2026123006-trolling-gurgle-4253@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

eth_start_xmit() reads dev->port_usb several times after it has dropped
dev->lock. gether_disconnect() clears the pointer under the lock, meaning
that the dev->port_usb can go away as soon as the lock drop.

  CPU0 eth_start_xmit()             CPU1 gether_disconnect()
  if (dev->port_usb && dev->port_usb->is_suspend)
    spin_unlock_irqrestore(&dev->lock)
                                    dev->port_usb = NULL
    ether_wakeup_host(dev->port_usb)    -> NULL pointer dereference

This patch first holds what the port_usb while the lock it held, making the
subsequent reads local.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 5c1168dbc508 ("usb: gadget: u_ether: prepare for NCM")
Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Fixes: 0a1af6dfa077 ("usb: gadget: f_ecm: Add suspend/resume and remote wakeup support")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
v2:
 - Add the missing Signed-off-by tag.
---
 drivers/usb/gadget/function/u_ether.c | 35 ++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/function/u_ether.c
--- a/drivers/usb/gadget/function/u_ether.c
+++ b/drivers/usb/gadget/function/u_ether.c
@@ -462,23 +462,29 @@ static netdev_tx_t eth_start_xmit(struct sk_buff *skb,
 	int			retval;
 	struct usb_request	*req = NULL;
 	unsigned long		flags;
-	struct usb_ep		*in;
-	u16			cdc_filter;
-
+	struct usb_ep		*in = NULL;
+	struct gether		*port;
+	u16			cdc_filter = 0;
+	u32			fixed_in_len = 0;
+	bool			is_fixed = false;
+	bool			multi_frame = false;
+
+	/* port_usb can go away as soon as the lock is dropped */
 	spin_lock_irqsave(&dev->lock, flags);
-	if (dev->port_usb) {
-		in = dev->port_usb->in_ep;
-		cdc_filter = dev->port_usb->cdc_filter;
-	} else {
-		in = NULL;
-		cdc_filter = 0;
+	port = dev->port_usb;
+	if (port) {
+		in = port->in_ep;
+		cdc_filter = port->cdc_filter;
+		is_fixed = port->is_fixed;
+		fixed_in_len = port->fixed_in_len;
+		multi_frame = port->supports_multi_frame;
 	}

-	if (dev->port_usb && dev->port_usb->is_suspend) {
+	if (port && port->is_suspend) {
 		DBG(dev, "Port suspended. Triggering wakeup\n");
 		netif_stop_queue(net);
 		spin_unlock_irqrestore(&dev->lock, flags);
-		ether_wakeup_host(dev->port_usb);
+		ether_wakeup_host(port);
 		return NETDEV_TX_BUSY;
 	}

@@ -546,8 +552,7 @@ static netdev_tx_t eth_start_xmit(struct sk_buff *skb,
 			/* Multi frame CDC protocols may store the frame for
 			 * later which is not a dropped frame.
 			 */
-			if (dev->port_usb &&
-					dev->port_usb->supports_multi_frame)
+			if (multi_frame)
 				goto multiframe;
 			goto drop;
 		}
@@ -559,9 +564,7 @@ static netdev_tx_t eth_start_xmit(struct sk_buff *skb,
 	req->complete = tx_complete;

 	/* NCM requires no zlp if transfer is dwNtbInMaxSize */
-	if (dev->port_usb &&
-	    dev->port_usb->is_fixed &&
-	    length == dev->port_usb->fixed_in_len &&
+	if (is_fixed && length == fixed_in_len &&
 	    (length % in->maxpacket) == 0)
 		req->zero = 0;
 	else
--
2.46.0
