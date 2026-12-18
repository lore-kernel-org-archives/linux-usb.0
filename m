Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618273;
	b=bgEOpbntuZOYa9f+TjzACeoS4ZuHDNmWLYvvpon5+RZCrQQ8Fr/D2ohwU/OPevBuAoDt
	 Iiqw5vGFI5t1B9hab+MrP+mZ5z+sUsyJO4s65Voe++5ri4A14MiJ11yEGtsqOSGGi54cA
	 fY8hNes+pTEoeKQkwPA/osEIM1XXdEBntjBfte8lC6gkUWdcXY1rGYzhcQk5Bu5bCZc19
	 RBrnL0+qMw4UdQRSPgZMmoggq8xBogFyNBmA2n87Eo0A0FhCRBDeVsMSCIZ6sfAVC4nzr
	 OftmSbAAIzARaW0a+2qoW5pmDzojNkfPcAeVZ50qRhwzR3GSD5v62vwE3xoUsqomq9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
	b=FGTmQma+3/wmXZz3MY7S/jqDLsJ9Yr7J+awraMqsqxbCTrtH6xR+hSELi/QN2PwwcKko
	 gJx++cPrcqy33Ejc/ovpOXEVTqm2rkKjLewCtfBaKA69fuF/AcxzGjljgP3+4er4KO6ef
	 Pmr5ahkJ6a/9byHrZqGlwn4Ll3iu7dPrJ7ZA8+MPhNTzx8zQBO4lDB8RJPUzz5WHOzCW2
	 7TZW3ijOm4LXsGdEbDmdm7JyFRNfoI9G44lc/8dvEpNDa58m8Ky7vF313h5RFTLyZbWnH
	 1SOcyTdn/h2sgMQho72erfGKsAlYgCJbke1AASHSzQPNCgBB/mBvEC+THQBXY6GiQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=doWItc4X;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1772C606A68E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1772C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=doWItc4X
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so17601205e9.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618271; x=1798223071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
        b=doWItc4XGguxfeIyHV7XMZgUimC/thYkYWJqhJxNQfxnK/ipW3W/tFlvqO2XsZM9/I
         MB0BzUfZRVOfj8NdZ9KS4qJsUxx/pqP5Ao6LQT8D1wOVKsVE6aqGLq0yOZqL0rnfsTnQ
         gdeUfZvJ/9CSJKdC02DQo9VMt90KwC3el8Pg4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618271; x=1798223071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txwZcbvHbkdLaWaOBVIkaRqV0JpTRVhOoJbuBSYMT7w=;
        b=FXp0/yzvX+0bowRlHyz8WjaMMrbZcNILnGETuEkKEyihoJsXXDjziSWDG47gKnqGX+
         7AGmWJyC4cDsYS3o7bQkwouNWZTCLsVG033YljSBMmrA2Er+oO0tpqcEp5FXFUyYLU/b
         tItfTpgkQYtyEGadGGbRcnD209BcMfNWjlPrnC9McnyxHlKp4MITt1zmicG0ZLXI+xpX
         Qi6K2gTQQj3ytYe+fPaUNDbXPyK6Zo8np+G10cyp6iUb7ykS8Hjm3+29oqvIjz+YMVb9
         88D2ot6YZz1gcmsIb7Klu8UfQouksVkRTpNszICWLJIEh0MCD4pT8le19+7V2egbcHUT
         lLnQ==
X-Gm-Message-State: AB4q+uEq7fqlojY6X1V62A2gmm4CvZCLYSTo3DS78epoZHZmYFu7+c9x
	dwORa3PdTYv3IDw5N9d++1o0cIe+QpLRSPwkVprvMObrVEZvtRrRdHK2oLnFvj0vgqo=
X-Gm-Gg: AZFdTZeES7pbCAPg4orIsCmBjT+hwIMhPEANE+IJykuc7U5gvmzvitxY1I42/f5bUKw
	083zfSGZ7sMXU2q6egqWtBALJaNzNpDdatHDZp5dLMlKH7Bf7wmWAaHN23TOAKugDEChygXTxtQ
	JRirs1n2RhzJq/0ywYyqQgNWvQ2kGAJOfcy9CshJgXNsEIoZg20JK/gdXHoL6HN0eC5siFQJmAq
	zaWJYkyrdZ4UasAZPChwY/t1Q3T+kJ00Yk0kcLzQphh/Ssw1CN6d3KTUchYpZx+p9rpN0wAXrti
	vjNhd2wxt7Qt0tLTXX1JyJd0FRDwR3ll15e0/irmWB446HEg4RtTOgh9X2IofbQUn7JmYMtMIa8
	YKyg915HfnpU7n7HsSRzlyVPUG4o40QekmGewtG+E2zHMFgGWq9uqw94aLU4YeHSgrv4AV3twgA
	H2q1xM4ehrxkz2ZbXieffN9aGk5Vseno2fbX4/eZSo+krBDYhA8ODC66Gzzx0P5W2c2uX5FU7qm
	5VDMbZRorXt/L1WJsBxHAInPHCZTD2ElWw2+wYsCpVQJHdVAsHOGEG+Cm2UA+Y1BHM7vhL4mK/H
	NvWcs6MFMtncGIhLJH4ZeJenF1gPsN3tG1sSPXG7U+SITmLWyYiopreibYL8bwo+9Ar6aqtsDmb
	gp+iBJ48tGVyxbFqFx/RdFa2UjF4yWU4bkjiI6Yw/wyDKka/VhLv+OGSflI3UQQnruo09CVnRwQ
	9/VfSakX9pJ0s8KNUqZbYGwjO+1d25R5AK1aM9F9kD5fM=
X-Received: by 2002:a05:600c:8597:b0:4bd:8c7e:736d with SMTP id 5b1f17b1804b1-4bd9e0dbc18mr88414015e9.28.1797618271250;
        Fri, 18 Dec 2026 10:24:31 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:30 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 5/5] usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable
Date: Fri, 18 Dec 2026 20:24:21 +0200
Message-ID: <20261218182422.49650-6-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261218182422.49650-1-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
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

A descriptor DMA isochronous OUT endpoint can be disabled by the core on
a BNA that the interrupt handler has not seen yet, for example when a
USB reset or a SET_INTERFACE on EP0 is handled first in the same
interrupt. The packets the core holds for it then stay at the head of
the shared Rx FIFO after the endpoint is gone: EP0 stalls, and a later
core reset times out waiting for the AHB master to go idle.

In dwc2_hsotg_ep_disable(), drain such an endpoint when it is active but
not enabled, as the BNA restart does, for up to 200 us. With nothing held
the drain costs one 25 us wait.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 3399931693f8..55125f7e7c3e 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2279,7 +2279,7 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 #define DWC2_ISOC_OUT_DRAIN_IDLE_US	25
 /* The longest the core may take to write a packet it took a descriptor for. */
 #define DWC2_ISOC_OUT_DRAIN_WRITE_US	100
-/* The longest a drain runs from the interrupt handler. */
+/* The longest a drain runs. */
 #define DWC2_ISOC_OUT_DRAIN_US		200
 
 static u32 dwc2_gadget_desc_buff_sts(struct dwc2_dma_desc *desc)
@@ -4537,6 +4537,19 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 
 	ctrl = dwc2_readl(hsotg, epctrl_reg);
 
+	/*
+	 * A descriptor DMA isochronous OUT endpoint that the core disabled on
+	 * a BNA not handled yet still holds packets, which would stall EP0
+	 * after the endpoint is gone. Drop them. The core holds such a packet
+	 * for a descriptor, so an Rx FIFO flush would not release it.
+	 */
+	if (using_desc_dma(hsotg) && hs_ep->isochronous && !dir_in &&
+	    hs_ep->desc_list && hs_ep->isoc_out_drain &&
+	    (ctrl & (DXEPCTL_USBACTEP | DXEPCTL_EPENA)) == DXEPCTL_USBACTEP) {
+		dwc2_writel(hsotg, ctrl | DXEPCTL_SNAK, epctrl_reg);
+		dwc2_gadget_isoc_out_drain(hs_ep, DWC2_ISOC_OUT_DRAIN_US);
+	}
+
 	if (ctrl & DXEPCTL_EPENA)
 		dwc2_hsotg_ep_stop_xfr(hsotg, hs_ep);
 
-- 
2.56.1.windows.1

