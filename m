Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620916;
	b=sS4zoSISyKUNksAIypDToHoVoM5JNp6UsusbAthfi9O2We+JTU3Stsd8/RY8g802gXM3
	 z3/vILIrkw8ip9dvRte6413ngtJ1j14z/fz3ABsFk51uQ9UI1IU4teJQjUOGbsJv8M6oZ
	 e9uNjesuvbjLwxpAWlRYThXD4ZqzCYXcSCtmIKKBGbYi5fWPlP7NljggLwQPiK5tvjQ0Y
	 HKK3tbOg4a1yQyXOWFg6lF0E4OjLTqWn4RnQgywCHOhfG48hEIEuCGhRrCeSPCcoXO2U5
	 DxpSJCADPhUYA8eUb7uS5eBDtoDPh4p83edKJ512r0mornieo520oaJYFA2h5pMpSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XZuGlSV9j+XuqlYWbv2VF2ZydbtaK66bLsnvNQg2GLM=;
	b=tGohQIKanw9tc9bVFIW1sblS3VIpN3gVIQWnPxD+oKu9r5e070mBkbXRoNngrTJpl0Al
	 woQTOrtv/lySYweSJN0Zt0S6QC7LjhN7dazwsyDiQdWbFl7gyT4ke8nh7IRJE9ONMq0l8
	 TJoQh03zQ5A7A4hxjHl7V8bRXptOxA50x6iOslRbKtCgp717zrrnDngqAuUWy49VKYgl5
	 Qhndyx1cF7vq4souv0Eatc+IGGeqVq4wQUQG9ry5Rauqm+ff0otAtF4cIKyXTh1DzWXlX
	 TeJM0dGumeoiPGa0KxLG2QRZQAFi9XHbKP3+nGMi09c+3GYPkxGrcY8tYuBBiSxZu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Do3bAca4;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F79606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Do3bAca4
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5624511ebc5so29970951cf.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620915; x=1799225715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZuGlSV9j+XuqlYWbv2VF2ZydbtaK66bLsnvNQg2GLM=;
        b=Do3bAca4XwvSEtS5ORXCLd9OncyCEQCEDgjJnomaS6rd+cC8QkTJSj/ldryv8xJZvg
         MpA8s1KG2T3PrXVF59sYQU0NTHgNX7rLzNL6kPIoVxkGp4U22/g8B1sdAQ0w6e059eqs
         HiZ8WXLgtCEoQDHvTa1cTDlMeURhiFWxgIFiqORIvqui78IikrjRj2oBJCbUjTjBdka0
         1B2fMyNy4KyjIiZBeL/r1bT8XkOrLDfCl9EawvULyecrdSWR5LjjXhtWclzajY+sQZJf
         foDUldlTv9UTBCYXPBS3Cviq0q0tjnvNBa0hx9PZAiEy25CCplY4TmrSVRra1ES2RgW3
         02RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620915; x=1799225715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZuGlSV9j+XuqlYWbv2VF2ZydbtaK66bLsnvNQg2GLM=;
        b=Lp7o/926no0AD8GNBjr5Th1ZtGz9ufwgCR9MJ1wwkiF0/Y7FejtnEAxMQL2DTs6iRX
         oXK4YPpWozMHnJfWhftotX8xoI09IZQ5CHZjHnKA/P/bbg92d4bPnwZVOj1AWOO5rmfi
         fnyrNXasnVVwLCkOaAtSE3aUmHVYcjR4QQ0x27bnMCaxy1W4G4vBn6HL54P8gGSxhrTs
         Tq1EczFQa22lH2//9fUW4r8lFEVMuz+HAI7NARkxGwWNBK072B7jSL+hC9P/VQC6HIcq
         B0oOwYJ8N7f9oi6POHx6o2p3+sEol7yM5dnbovsbnM8WIZwfX60cYB0ynkfoyWpNMyAv
         nGJA==
X-Gm-Message-State: AB4q+uF4CLlRrsL6fM1okxeAP0uK4nGLmRw8YGOM/6pdzfnnzJW1Rr8K
	xEoxOjdaxgp2rGI0uoDFddSF9DO3trsjey5s0JFzDWWY7WWgC+SWFRr3YzD9Yg==
X-Gm-Gg: AZFdTZeqKGQ0uQyc6lBgc7WZCaG0ZXK7I/0AIwvlTrKSxclcTppO+UfqH6nwpQ49lir
	xG/3LHL17aeNZ1/00yFZYH9ui3TJKEQ5Kn814v6sc2SiY75M5/ylCzuPtbwFE6OsXabuZ7yQm56
	vjk4ySbkD4S8aRfYeGGkwHZU2Ng6ZB6G6ZyVgCxonfRqKeMCQSUqwGbtkrQzg6tBwdxHanFOU56
	jBygxrVSMuxaTkISAqdMtmTB04kc9CtYgL0eOjrh9K7snKO68NZATpdx01ClB6PEerZfOz5dQmE
	iczpf79KyQRGeOc7fiBHOQLQw7Qlu3fXK3K8tR/MmRiIUCHn4UVqr3GnLnft1Qv5CeSYvK3Mawo
	jv8ZXWI9fUtvnIlvQ2bG751Yni67kRJUzZQle/iBEB/ufUj4ql/o7qXTvT+2AGAjLqluIuMsucB
	e+eazsI/HdoxHg6y8SSP7wp41BNYE00ABZGC8OJPDEjjvAiIwuQOY6M3+X6OMjtcVcZJZkiyM0w
	XZ9MqJIT2XwTvkrLpZYBVnTWdE5ebsjGNhT4XfUJbKFr/iuKcG515eYgQHn6AYYotMmOMHAff1O
	rFxobzRIIO3qxgKQfrCP01OT1ooAv/OT5gXcub2yUL4gFcL0mjkoZqOc+bGf2gkdLkWVBOjNVhD
	+ev3cCOUt/rT0pc7EMxOmElhJBupsdHseArFdXQ==
X-Received: by 2002:a05:620a:178e:b0:95b:1444:3e69 with SMTP id af79cd13be357-95b144440efmr3104450085a.28.1798620915207;
        Wed, 30 Dec 2026 00:55:15 -0800 (PST)
Received: from gentoo ([95.161.159.135])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm2357906085a.28.2026.12.30.00.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:55:14 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] usb: host: xhci-plat: drop USB3 root hub without a USB3 PHY
Date: Wed, 30 Dec 2026 11:55:06 +0300
Message-ID: <20261230085506.2681481-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The port count comes from the extended capabilities, not from the PHY
list, so the xHC also advertises SuperSpeed ports when only the USB2
lanes are wired up.  Polling such a port drives a PHY pipe nobody powered
and nobody is clocking: the first commands time out (GSTS.CSR_TIMEOUT),
the controller raises USBSTS.HSE and stops its command ring, and then no
port can be enabled anymore, including the working USB2 ones.

Skip the SuperSpeed root hub when the node has phys but no usb3-phy, and
do it before the hcd is added, otherwise those ports are already being
polled.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/host/xhci-plat.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 6fd595f..40311bc 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -102,7 +102,25 @@ static int xhci_plat_setup(struct usb_hcd *hcd)
 	if (ret)
 		return ret;
 
-	return xhci_gen_setup(hcd, xhci_plat_quirks);
+	ret = xhci_gen_setup(hcd, xhci_plat_quirks);
+	if (ret)
+		return ret;
+
+	/*
+	 * The xHC counts its ports from the extended capabilities, not from
+	 * the PHY list, so it also advertises SuperSpeed ports when only the
+	 * USB2 lanes are wired up.  Polling such a port drives a PHY pipe
+	 * nobody powered and nobody is clocking: the first commands time out
+	 * (GSTS.CSR_TIMEOUT), the controller raises USBSTS.HSE and stops its
+	 * command ring, and then no port can be enabled anymore.  Without a
+	 * usb3-phy the SuperSpeed root hub is unusable, so do not register it.
+	 */
+	if (device_property_present(hcd->self.sysdev, "phys") &&
+	    device_property_match_string(hcd->self.sysdev, "phy-names",
+					 "usb3-phy") < 0)
+		hcd_to_xhci(hcd)->usb3_rhub.num_ports = 0;
+
+	return 0;
 }
 
 static int xhci_plat_start(struct usb_hcd *hcd)
-- 
2.56.1

