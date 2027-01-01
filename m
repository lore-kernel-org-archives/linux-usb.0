Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762679;
	b=qqVjMnTt/oPjOx5RXSYPbzEYvY8VnyPqP+Lugt5l80SfP6bS0/VM7ldqefDBb6Ft/g3S
	 ZfSNCi84PweH//LL2VKCQkm89Z7Cy9cwjKN/SSYVT5kaCxQx2HmSmxLTQGZbbseOgBmna
	 BH2yyj1oDw2ggdQo4Uq7hdgsVKHTfIbK3U/3FHLD+PA2g8G4N2rFZlcssn1kfviPU9VEN
	 r37FwX6A4b5Y4nRNSQgj9DMWOsfQOAkWu49CRarhfNTFZkheY9cZb72rZ8l16h1mDxqlH
	 wur8iIN5M/bjCFOAClH0fr8aZwkupv5Y0BLMCWIZszmYP5sekZn+DCQvBUhCsEd3Nfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
	b=HTFA5NLj8YcE1ijetiL2yHhScowpoc4TYClnNSYkbY9KVTVuCNe5sj0ezmewpcsCXdH9
	 u+KmPUtzKVyxCo2Lg+bLrw1qB3IkLUUF9caVOaWJnU5G/7oppFG9rP2ISCq3CUnxEBl8g
	 su9daCP0kBMxnttJ3Dkyq66kOtCJq47fOXem039Czmoo+bDZRPQxmK0ba5JFzaFa6DNHO
	 BmfONy1QafhvLEIuF0aySEb0EspmjHdfOOPPMWBugHRTPR1lq+7OsMsa3VKPayU7YcByc
	 3+Yd3Vnz9I9n5ft7JcF6iJ1JXZM5tNKYMF+srd9t+UK2wSzMMSzTVGbwLxEUnIkJbNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI41BuEq;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E1C606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 00:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zI41BuEq
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so2337005e9.3
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 16:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762677; x=1799367477; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
        b=zI41BuEqr57awQJzxQPwL65Iw4s1hm1sviTLOFizfNE4Ao3x7J2WFCrYaaJMu9fYPE
         wdg/CRtQW6lEkvGIIULAPy2mUG5ShC2lVMQ7Vi+uVCh22nwBMeX/Zxwh5uJE1S4sCSl6
         2b7HMKAB2qoxghFeAuFr1rnmmUCfQsP9D8bbHlpeeHorpT2/r+cmA7RSMxAFjyF5+Rq7
         Q+Aotl0AXzvCzVe2jTBZh8uQ1ynW/ztXVknP2FEDAMFEwXv0ASIAtJ9bMqfZeFYSTDNB
         4zb/9KKykFaz/OL6zD3FUx6ebrcjXOGZkHUDBHKmWwFJcTUyJGw67N1CJy7nTzkmP+yd
         AXjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762677; x=1799367477;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yC1853tRRIXMJGYx3MXsYiizZ2B51xNJTAQrIqwqzDA=;
        b=Yb0Q1mGhVbtuZWt7NEdRYgLCE8RTUpze/e+XhmWsoOkKvaKapMfKz7ecLpkNZXdyfy
         Wgg2EvkpuysXwUMOqcvqNxsb8Oc1yJRguUdwePGSROtnCPGoSK1WWvb/ZUWKRtvyRM49
         wWGEXKpjxcwKHctah75+PxKldo+Zpb6RhhIZrRiy8lsNG0x5lHyPlD1ucIWkyLm+yFH2
         dzvg0X7++YouIOCe9djT5iXr++wojLU50P4fU43RJSCku1dMVCchYWnpem6bP7EdvKsF
         30214AxFCC4rIHZvXAqmqMGbQLrOXDAZeEbOtw2qh7gklevlCMpfI4W81cW3BW32IOlZ
         d8PA==
X-Gm-Message-State: AB4q+uGOrt7kUhx5g96GbINr6AQGzjoqOAKg+nMqCmHLxCD6LmzlQqdp
	fi0KzZ2RGgK29/tHRlsMt0exdu7z7jtI592V0dgGFs8ILFieTXFUF8dDMezJth5l
X-Gm-Gg: AZFdTZdEKdPR3MJh4DJOw2/vvFp60UjzhfguquTDPJ72NYmbmuODA57VmRt/K042H56
	SvbJkNEaic/T+ndjfvnxkzDnNxlaNlPYH1Gh6Urida78sw7DMn+GaTpoN2yNa5f9xdMTv6o7MKD
	j9TIS6cuiQP9A0YUVJahHV0nJlAN8bV6Pnd4DNNjxwpxfVUwAnxxon1b12YiE+PTN08MNS8Qv83
	yiJ4+oQ5+sr2EwMYnEgYPgLMSZD3WEJcxRucbc7HK/8rYnXnOUZakjFZVs/FeF2z+xhpyXVsMjb
	rqSHbO85EFoUDKuMAqRPstvCHbDFDaQREFLJ47XFHtbq31g3MuabPRBNb+xOdWe7EEn8fYdE1zA
	81wX8LoAZBObKDHvoSQCT8upGleC+Nd5xSp7609vG43HQymL/x+YIaw5kI7MenrJaMkZI7yK2hp
	8kiWRJTqzyqlxPsZxWaJJnZi/k4rjRYKDIqn6R1rh/2zqq9v7DRsEYCEfPh0m/cCRIc/mKu/zEQ
	srHtd7mQsksjTeILb3g1BPZDGuN0jYTe+elbxWXpg7O9GxpOHr9hZv6vYhZqE7ZcK9uYSenbTFe
	qsDQecEG8S7dsZLf3AYD4Un1jEBsXMeU4FWndksjWvUw7nGkM+T8qUOmsg==
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr64151115e9.26.1798762677550;
        Thu, 31 Dec 2026 16:17:57 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm151397605e9.13.2026.12.31.16.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:57 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:51 +0300
Subject: [PATCH] usb: chipidea: udc: check the endpoint number of
 ENDPOINT_HALT requests
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-chipidea-windex-ep-v1-1-a5f7c1229bcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSGEdMfBXjAtsfGBa1aeWSE
 N7dqstvcc5OGcmQ6VbtlLBYtlcoaE4VubELA9h8MUktbSPnmt1o0Tw6Xi14bIzIclUV7VUv2lI
 JY0Jv2296f/yd5+cE9/6e6Dg+Jrpuh3YAAAA=
X-Change-ID: 20261230-chipidea-windex-ep-274424f44546
To: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762676; l=2318;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RiB33/GA3fKZRAs1ms1rXQpy9ImKnAy/cXJ4id482mg=;
 b=4nNnO4H5tsI+jutWmj4Lskp0NmNItP2Ezi+SmmBszHtUxinaD0TBNHEnY5YlzRNt4rS58qbwN
 HtKawckOvnrBwioEZzwyfKkWgvkJ2qEQsMKxlyOapX3HpK/7qBwppe9
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The SET_FEATURE and CLEAR_FEATURE(ENDPOINT_HALT) handlers in
isr_setup_packet_handler() take the endpoint number from wIndex and,
for IN endpoints, add hw_ep_max / 2 to index ci_hw_ep[]. Only the first
hw_ep_max entries are set up by init_eps(); the rest of the ENDPT_MAX
array stays zeroed. On a controller with fewer than 16 endpoints per
direction, a CLEAR_FEATURE for an IN endpoint number of hw_ep_max / 2 or
above makes usb_ep_clear_halt() dereference a NULL ep->ops, so a USB
host can crash the gadget with a single control request. An OUT
endpoint number in that range selects an IN endpoint instead.

Ignore requests for endpoint numbers the controller does not have, so
that they are stalled like other invalid requests.

Fixes: 4c5212b76889 ("USB: gadget: Fix bug in endpoint feature request processing in ci13xxx_udc")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Same class as the dwc2 ep_from_windex fix. Affects controllers whose
DCCPARAMS.DEN is below 16 (for example 8 endpoints per direction on
i.MX6-class OTG cores). Based on current mainline (f69035c81d). No
reproducer was run and I have no such hardware. Build-tested with
LLVM=1 W=1 and USB_CHIPIDEA=m, USB_CHIPIDEA_UDC=y.
---
 drivers/usb/chipidea/udc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index c5f553a28d..10299097b5 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -1380,6 +1380,8 @@ __acquires(ci->lock)
 			num  = le16_to_cpu(req.wIndex);
 			dir = (num & USB_ENDPOINT_DIR_MASK) ? TX : RX;
 			num &= USB_ENDPOINT_NUMBER_MASK;
+			if (num >= ci->hw_ep_max / 2)
+				break;
 			if (dir == TX)
 				num += ci->hw_ep_max / 2;
 			if (!ci->ci_hw_ep[num].wedge) {
@@ -1432,6 +1434,8 @@ __acquires(ci->lock)
 			num  = le16_to_cpu(req.wIndex);
 			dir = (num & USB_ENDPOINT_DIR_MASK) ? TX : RX;
 			num &= USB_ENDPOINT_NUMBER_MASK;
+			if (num >= ci->hw_ep_max / 2)
+				break;
 			if (dir == TX)
 				num += ci->hw_ep_max / 2;
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-chipidea-windex-ep-274424f44546

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

