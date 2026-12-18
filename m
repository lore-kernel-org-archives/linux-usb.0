Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618270;
	b=NH9eSRBN7h7q2KOblehcetNsxr2vZFPf3NMihxxE0Xs1L0blGcNS4tktwTHWmlWTWrSo
	 4gSK3VdKsCZKV+EVAxYgJvmXZfQ0TcrdQUiXqwXCtoEXP3LogTtPTgTQIBRVJt8F9xQAY
	 qtJjQQr7fRhORC/wwnn2OIzvaO/rSEOWm/K8jhjyq/+oBRaGtkjWCjmBv+Mwwm1GubWCK
	 Nhw6wXk/EDf48gqbyLoNlr5tRaYQr7DkuUDpLe/9AKMVyts9NmA/Fcr5qBonEmz1BoiuJ
	 PjUjFgJlX9y8oZlo+0OXaRQEz5/vu5V3igk/2ow9U+8N9GnbwOrEGa77kCEZqUNEHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
	b=c9V9BjxfDSpjTx6r+cR0w5EDJdMLbbHTiTHulceEWlheTsSJmYxsD0/EXGp2xo817Yfz
	 jdueOD3cG8z39S8aaJuF1KuSzyjDVVfqm1ERwN2iKXh/5Ghs8gC2NpcgNXEqvaBLQis7W
	 +rCQw+Jrf6yz2BvYAtwXEkx925ErZGwL7flU80qFByawHyLdxHmylnPd9iNj+LI1P4dQ3
	 jEtfCGCWrkg978PZvnVV/FNwkDH+HGpx6asAf812my/B72y9wW53yOtFH9kBiyUPDzlRz
	 RPXPSQ0XiJoADidkSApFR2roQ2j65csgD4fAU81u7JeJMl8q5J0QEU8y83sbfQu6F4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=Ff0KZ+R8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A241606A698
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A241606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=Ff0KZ+R8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18679925e9.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618268; x=1798223068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
        b=Ff0KZ+R8eHjEP1SASU0FSUsp3GsswtNDi5YNlh6TUn/pCT7ZzSnXt31dRGJBLJRjWg
         aTmgdf4Afi0hSk4DoWiQumzTo/xJPSDfvFWtepNjQx4ueUDocLRcJfyvvXU3nid/biiS
         T6Vi2HkeDOwaJpnwJ/M5i0yNCJFyU+0Bs5Shk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618268; x=1798223068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V14QB5JcHfrmfRjmFI7cINsklFQu962JtutVVH7B9jQ=;
        b=20fQjaR5Vc8j1JV7pja+hK2D74cqx0k851Q5ztOF2eVeIlxtdVZ2cnv5exOGipU5iq
         Ihd0hDg1oqLNnb5cAMn13Ys4yHq/8wuy1kbdi+brADfpkd2MKgdKV1XAwa7rQOPhh7bM
         vOwFfPzvL+L4oHnGMk7rG36H6eOGRt9/Ed5KxWSDuBct1IpBpS4Dlbg9BMouPw83UXjc
         yuCh/vboDyrecUmX3Y0uJBZ3ZJrdDryjIXyrT9PS0g9rrB0+Aa+xAJR+K0kWAZIfH/vi
         Az9twKFjUqUNhZx/aS8clfagXsDNUjr0/MsuJXG+V7ifsXCeNK7xejqZfBKUeMknRXMf
         X5Fw==
X-Gm-Message-State: AB4q+uEgl5aJzcWtD8b6PGFe0Gi93XEUjH6KAMm9hpbVj5aQ/KzIb+FI
	OH2FCwZaLt818Zd6JmE+1ztxqAO0dsgKkE0IYKHDG3xykRXD1atskyb7sSJv0AXTbkg=
X-Gm-Gg: AZFdTZd7TG1OFRbc3rtCaAQGQUBrW93zFO3sZVlhtCNZvq8bnvTHP/6peQ3JJbDVFbv
	ogWnAwq7+9ikHRjQxqk0RO52WzKuaUJMdG+xfMVtpN88MJdLmg7JumziG7VCRwSVErjnUZtA4Qu
	HS2G9yj97Ht169IVl4qKSAPGvYtfZNOooV5ptCiBzUSATFzjfpfJ0/BLpvVjwJ9vB79RZ12pal3
	PcJciEe3CSjomAM8jRvLv/+o6h5KJA7ZADX5Dt0ZVmrstO121KtGQw060PtCMQY83k2lJhWNql8
	uw7W9b/ZgAIanj65csBgo6Rz1yw+/pooV02dCw9NiA6047pCO0+qUHKwQLoa9B3q/l7BPJfuT1f
	n2Gy4TbCYaSTEnrFmYpI2tPhlRsUQOm+zMvF1BRBvdObeL3pHI8TnVtxudgheItcgP0qfDq86Ci
	r/anlDn9bXvWMjWIcQWjpNbJ+cJyeq563Z8sIqUFhOc+7YFwGydJT0Iw4ioDiq/TBZiVeXT1UYF
	EoRhwJuHiuD28F67OsQ5Jhhl8ZJ5IlTEY+abC9ABt96cHuYwn900PJZV34aUfde0HDL8ksE/PyJ
	srhp/UorwJKfU7oddZeygpAnWsiPxfYe/vzu86jGwCSNEP7HzEfO3dDMaVyBJX+OJHKhteQDrvA
	GPHpUwi758fvJj78ZZJFoLxM3ioXe4iIkV7cuC8gm22yr/gOrOD+kAFUbiZVs7G9oPMRuodJLRi
	CbAiK1IzPuI2NEWWHWBILajZjpyiULUYiQbrmoDFDBN8c=
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd9e0aea58mr123800525e9.9.1797618268528;
        Fri, 18 Dec 2026 10:24:28 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:28 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 3/5] usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
Date: Fri, 18 Dec 2026 20:24:19 +0200
Message-ID: <20261218182422.49650-4-vadim@yuzi.co>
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

dwc2_gadget_complete_isoc_request_ddma() walks the ring from
compl_desc while descriptors read DMA done, and leaves them that way.
A descriptor is written again only when a request is queued into it, so
after a lap of the ring the loop can reach a descriptor still marked
done from the previous lap. Today that happens when the queue has run
empty, and the loop stops with "ISOC EP queue empty". Once a request
can be queued while the chain is stopped, as the next patch does for a
BNA restart, the loop would give that request back with the status of
an old packet.

Mark an OUT descriptor host busy before its request is given back.
Isochronous IN is left as it is.

Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 4440dc4542f6..970e98e0865d 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -2253,6 +2253,16 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 				DEV_DMA_ISOC_FRNUM_SHIFT;
 		}
 
+		/*
+		 * Left as DMA done, an OUT descriptor would be taken for a
+		 * completion once more when the loop reaches it on the next
+		 * lap of the ring before it is filled again.
+		 */
+		if (!hs_ep->dir_in)
+			WRITE_ONCE(hs_ep->desc_list[hs_ep->compl_desc].status,
+				   DEV_DMA_BUFF_STS_HBUSY <<
+				   DEV_DMA_BUFF_STS_SHIFT);
+
 		dwc2_hsotg_complete_request(hsotg, hs_ep, hs_req, 0);
 
 		hs_ep->compl_desc++;
-- 
2.56.1.windows.1

