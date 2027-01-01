Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762618;
	b=26JHn/35I/SsjRpBz3e13C85jd0Hs5ANxPOboIjAvGsfWCI/i9gL7O3/DoiledzZlYei
	 aueouD5MFfZ4s07oUPJJHViww+GI2DGYWbHjSnsL/IRPBJ22HOGAvWEYK797tMNaVXKS7
	 IcUPZqDmWGThbaFgQUCWC+va2eYISxfEM4TuJ5QFDM2TiBTE/oHH2wchhMFPg3uIx7bfA
	 bHkSeWmIzj4S7xWB7nC3YOhFcm9sQSfmxR+dEktOy8Rj/HVaByhTsMQ6jgtcOkgp392u6
	 5aKMfIwPyM/KBViF8mZ5aGSM5RHXhY7mPtfj2TBrUsxLXQSbP+IHXvrtp5Ov3talhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
	b=AGLt3rj1c8MyTS4Vfu4vZA/um0Va2JyDWl+b1OjIjxhNni9DQGQ5i0znPbS/2EJFnxgs
	 KY2aeH+t7xUkZxp/LkG/csJWCISBoh6QtYx3KsODhGVOuLRVjN1U6P91SBTu2Fo5xa0F/
	 JkfAAeO7/c4DSI1GbkkNcRj5GsJa2dd13FyhlqBxmwbKUxDTmKLd+tyd8d0sOko8GpuEY
	 48bAOCvhEgZDmig1Pn/+ymdxlNsD4tpdYycRxuy445kZBWSaCeN+y8XLwoJL5odW/D25N
	 VDAVZ+k2rWS1lhdrdj8W68/jziQf0dRiQIiLMnBDKumD1Ux3hQB9AGcWPJwHg5NfMxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBOTerq5;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34111606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34111606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBOTerq5
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso5785895e9.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 16:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762617; x=1799367417; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
        b=zBOTerq5jhFxHFjFc7KUsCbenvjiaA/P9V0Pr3MjWrXAiNPCqp/7QUEY4L80CE1cam
         vgNWU6LEyMD4F+wIJjWdAOP977cdJ30GnBeEru0Dupq6dsY/lfowYuPJt9J04k2YAju1
         vG/EdGcL1Tff8HnasX109V9UuPrteac73HXwNUzPuilnuot6cRf146sDwGQPpdzGNtBW
         NUHLJnnz9EIvXCE4dz/6+QmC74scpd0V767VmBVSRZWfhaB3DlKiQNi85/q92j9fOghN
         Q/Gf3ZOQWopSp9LOIH9x5dXKGogOTP7yvDmR1iajajExh3mKFe/BoaHZhGAHhlEjQEM9
         2A7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762617; x=1799367417;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
        b=tTZtaEc0ZkbKXVYJkfTook6k9rCSscDyyoWp8C92tIaBLBh3QijybVEoW4ebKKdBJv
         g3xtNk1uR9z8mdWPn2QGYWINhfkrYK+zNWfatEfgaIqGk7ZUjr7YXYu9RCXZAqV1ptIj
         yQ304lxK7FwXucTfVz4Z6ZW46JAVPu7W9fEUY7Z2Gck/j6+Xfgr4ZjStD/SGxaSXrARE
         MM1d7aeA5PaOYOZ3sB5zKe6VsLpl55tBFbygPjBkXfXHzIyourgvGa8KmavFNJL6msnY
         fKbxoFYy3YfhsWMnK9k+QLArFoppql8v3VnkJmxYmQRokJcYWUIR6JGgQxwcpESH8b8t
         wiyw==
X-Forwarded-Encrypted: i=1; AL+hErG0MF93K5sebGNH5eHvjI+Kh8c0JKWmA6FeDkUHi0FLKJwg2eR4yxkKIJ+4PavE28M5zLXsL+V1omY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+dB5ZQgygb6wBX71UpszB+AMIbisHiWavvb2hJxW+8VNgFM7B
	I3feLdcAPbPz5DIXZ3tCj4ExLEPYSbui4XWGb1DCyRXk1HnwDY4o6HfE
X-Gm-Gg: AZFdTZe7S10n16ayAA0UKOTMPnwHYelJyNhPnhThKmbbTMjuGHsrGJY4s/vZMnY57ze
	8BlosIgxMWNS1svFu7H8g/xDVAg5Df/lvhf9OxLoWxBSrEYqRlmf/swjCda3/gVA6seYUY7DmIt
	gvg3RiA7L2Uf02MhNpNd3GUHHIsDTze2aVV2L7ZV/brOh1yge0D28unTumOhLHPg8sqVGveY2uR
	qJFgbGuQi17sl8f2tpynmm/cBwHN8/RmiFhqqQl7GwCFn2V4HLhH+Spre5D1BDCIMRyal7rL/qn
	5L5e1h08KXQMF5HDBy+i/UTaiP+2BknF9qVy+9AfUOT930COVJ8BQYguKRM1QT/aYLVldcLNAjB
	1fbL1hMKfy41StoGwgkOXR9nD3TmyzGhiOi3xrBg9v8aWb4I/gviP0DKb5CQKo3pa3Ae/4nRwzS
	lO6hleZOLRGVxtcpJFUAJX2KUNNat1w327EZgLVAoUxSIKlboMdjYQge2gVzMi3SGTY9IPSga5J
	2oHfT5s4ZLtFh1CT3ocYLtxO/y2Wp6jXeh3fU7Qwd1UpvUzNxn7wsXzPaN2rDZIwM9Mci+86//0
	4s8kzkM1sJyKGWrkvq9xwreFl+SoolptRx8b224ILSLVCaLvbr8uOzDuYA==
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr431042875e9.21.1798762616549;
        Thu, 31 Dec 2026 16:16:56 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm503210175e9.4.2026.12.31.16.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:56 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:50 +0300
Subject: [PATCH] usb: renesas_usbhs: check the endpoint number from wIndex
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
Message-Id: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEghQQV6kYEmOKGVIUlxYJ5
 e4EOr7h/wOUk7BCXx2Q+Csq71hgHhXQ7OOLUcZisLV1xjY1bhpmxcQkK/4kjrzj1LW+CUTkjIc
 Srokn2e/pc/hbt7Awfa4T5HwCHWwMd3YAAAA=
X-Change-ID: 20261230-usbhs-recip-windex-f87a3bccc61a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-usb@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762615; l=1865;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=IPkckfIT8q2QpP+Mlt448BJIEuI5dM/9gctTOAZp1NQ=;
 b=axnwbOgMPqaSPgMc+tzJR4x/XQ7g2tZRcENpTBJX60IKP1V2m4TWC3W8r34o+iAHXJmCzeHzW
 vLp4MYQ5zvYBj4H7gNQc5jc248PxCjjDuDcKKd0nUvSUMhH5iLHGy0U
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

usbhsg_recip_run_handle() takes the endpoint number of a standard
GET_STATUS, SET_FEATURE or CLEAR_FEATURE request from wIndex, which can
be 0 to 15, and uses it to index gpriv->uep[]. That array has one entry
per pipe, and the default pipe configuration used by RZ/G2L and older
SH-Mobile parts has only 10 pipes. A USB host can therefore make the
gadget read past the array and use the pipe pointer it finds there.

Reject endpoint numbers beyond uep_size, as is already done for
requests without a pipe.

Fixes: 2f98382dcdfe ("usb: renesas_usbhs: Add Renesas USBHS Gadget")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Same class as the dwc2 ep_from_windex fix. Only configurations with
fewer than 16 pipes are affected (the default pipe table, used by
RZ/G2L). Based on current mainline (f69035c81d). No reproducer was run
and I have no such hardware. Build-tested with LLVM=1 W=1 and
USB_RENESAS_USBHS_UDC=m (COMPILE_TEST).
---
 drivers/usb/renesas_usbhs/mod_gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/renesas_usbhs/mod_gadget.c b/drivers/usb/renesas_usbhs/mod_gadget.c
index 92f4f35f8b..efea0d1389 100644
--- a/drivers/usb/renesas_usbhs/mod_gadget.c
+++ b/drivers/usb/renesas_usbhs/mod_gadget.c
@@ -413,6 +413,11 @@ static int usbhsg_recip_run_handle(struct usbhs_priv *priv,
 		    struct usb_ctrlrequest *ctrl);
 	char *msg;
 
+	if (nth >= gpriv->uep_size) {
+		dev_err(dev, "wrong recip request\n");
+		return -EINVAL;
+	}
+
 	uep = usbhsg_gpriv_to_nth_uep(gpriv, nth);
 	pipe = usbhsg_uep_to_pipe(uep);
 	if (!pipe) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-usbhs-recip-windex-f87a3bccc61a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

