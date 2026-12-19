Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661287;
	b=imf/+RuoN0M2crwzBi5Pb64CDEClGIKGJeykA+zNs0DrIJ8g5Ao0SVG82F32YoYa6SNg
	 5EipzqHXMXvM0Tsf85m1FdJ2I/3YFB1oTOzmFkof1z7uUSqLJxm1fzwz9aKSDLk/gHsck
	 Qm3rCjjQpe3cxF+1lx6plXi3v65/c04EbSgJmlXb7nyTIn8dsHlNYYVJ56b9vmfcbI4A5
	 HhDLtbFmx09R/R4ILkjqhifGOE4Jq9n6gCxNnGG0n/DgY6gzkZ1sLfedPi0KZ7oRa7Ahf
	 2NCOT5Y7Vw9MBZEHEHEHDvFdM/ilBNfE6IQAH+/Wb6m9WnQMTF8b/Wn6QEM7T76RgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ztSbBbmLvp2PtPNDb6Nn+5oTGL1Os06CVVvpEz4D/GU=;
	b=Bfy2+pVeTDV6C0UWBcaqmN/iQIjUdd4kLOsS+1t4e0wDfmLRmShjVywtsWE/Sl6ccn77
	 dieqRHOmHt2WEJRiIqlFH1RpfsmvC9YryPBc95d+m9gL/nVbt8Vdr4wPR3Gx/kmzG9bS/
	 oMJdP3FRwr0JuktfrBwUfG3KUr2jyTy4fWWtZN9dQGmB6Ue9jVIKa/S0I1/R0Px0C3ST+
	 gRwKRvFdIAFCGgK/ZIKAUlEIytNLSjZ6mCb7zm8My2++UcdXkPWMCnve0gO9n+5RqQ1Z+
	 PJ2DiIAY0xSRLVtNUpfkrNsLRX+xTwip73CEytkCSIRcK+hZJU1qoqhtfmBwWfSVdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0U9j9W2;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD5B606A682
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD5B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0U9j9W2
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3539509a12.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 22:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661287; x=1798266087; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztSbBbmLvp2PtPNDb6Nn+5oTGL1Os06CVVvpEz4D/GU=;
        b=M0U9j9W2qlN40oN78ZdS8926ItK4Qf+s/Nd+O0JLNO8zzYV45JW6nkpMkE/4rnrTUe
         90nYnDYkb0K4+9AO39UyeylgadzW6tUR5XsZlCoogH28RCz5Gq6rggrb5GG/vuye3PMu
         uhmNOk8dLbfE1xLAinpD/NZh1Ux0EtdOF9TCZ6PXqbRiOneDUpe15Tptvt9qtQafzx+T
         cFLUnSEIkuO1DRtrx7SFe1I0qPhJ0GadAtjZdGFsNj5oGoJR/ernX9Hq4FaOM6amvS5i
         sgvOFhHgKPCqEndLP+ujW1+lEB4UynjvmK54fyps0XtIRzjdikR4Xuh6US0d8YTDl8Wj
         fQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661287; x=1798266087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztSbBbmLvp2PtPNDb6Nn+5oTGL1Os06CVVvpEz4D/GU=;
        b=mAHaVXNQb5n50pMxCWcpN13XHh6NvZWPPToT363vrkS8bBgNL9Lw9ZZh2FlRISUD4V
         IMl1667NX5m8LanIzFARqjouwP6+dKVuhexUAb7jsx0kHfKjO0CbU0q1SVJsU+U+2TUD
         whHuZ18ODxHBgrIVb5Bg37K0qgsJDETnxuMoSQbBOmcegb2TCauQpJvze/73HCpEAA97
         InMtzO6HdMZrMr/90SRTXy4D27wsJlQ5VTw4QdXYNPdIXcwh8PmhouRRS8EKNPvI4Nab
         vJ2aDR9Iwu+NJnn6+BPXoLs7hTaaVCWr97HUrzcLLHVGoIAsliU6tRhyHNKt0s/RczcX
         UiyQ==
X-Forwarded-Encrypted: i=1; AL+hErHOgNwF9EuS9W8TIB2RI4090eRdapz7mBBtXODIkvUN1EzItn5G4+MM8THisUKhr98oSO2YG9LIhiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEa3UZSVqqzs0KFbdF5HFzLXfWn9QVbnm6B0gI+d1vnWWC7AuU
	aRxdoCGyuu41UOf7TutofSHgfslIVzLSGpZDwHGRhTD4oYudiIbYhYApoThus02z1jSKt0Bbhq3
	UNJr5GHncvkttuDBOzQ==
X-Received: from pgbbq21.prod.google.com ([2002:a05:6a02:455:b0:ce3:cbb8:cb85])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:2583:b0:423:b622:c7d4 with SMTP id adf61e73a8af0-42cb61b12c3mr933283637.17.1797661286696;
 Fri, 18 Dec 2026 22:21:26 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:18 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=4367; i=rdbabiera@google.com;
 h=from:subject; bh=kkNeVa+hsf+HYeP6zqkdFgFhedT9FP86c4WiuMcxuX8=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGKedf3bPi9kj9a/pNgz2XG3NscXdzMcMfnxMLfTP
 v3KddvUjlIWBjEuBlkxRRbukkvSp8L3OnBYFS+AmcPKBDKEgYtTACZy9w3D/wrZjPRG661pk95X
 LT1+43RO9am6c6+Omk6MP5Sy92W3dAXDP6N2tfuBqQ51axTEbAL+WCX0Zp46ZVrx++fXtmez5kc oMAEA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-11-rdbabiera@google.com>
Subject: [PATCH 2/7] usb: dwc3: Add glue hooks around the core soft reset
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

A workaround for DWC_usb31 2.10a and earlier must drive the phy around
DCTL.CSFTRST, which only the glue knows how to do.

Add soft_reset_prepare, soft_reset_asserted and soft_reset_done glue
ops and call them from dwc3_core_soft_reset(). On timeout, finish the
sequence before returning -ETIMEDOUT, so that soft_reset_done can undo
what soft_reset_prepare did.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/core.c | 18 +++++++++++++-----
 drivers/usb/dwc3/core.h | 27 +++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576..504f266f1af4 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -372,6 +372,7 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 {
 	u32		reg;
 	int		retries = 1000;
+	int		ret = 0;
 
 	/*
 	 * We're resetting only the device side because, if we're in host mode,
@@ -381,11 +382,15 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST)
 		return 0;
 
+	dwc3_soft_reset_prepare(dwc);
+
 	reg = dwc3_readl(dwc, DWC3_DCTL);
 	reg |= DWC3_DCTL_CSFTRST;
 	reg &= ~DWC3_DCTL_RUN_STOP;
 	dwc3_gadget_dctl_write_safe(dwc, reg);
 
+	dwc3_soft_reset_asserted(dwc);
+
 	/*
 	 * For DWC_usb31 controller 1.90a and later, the DCTL.CSFRST bit
 	 * is cleared only after all the clocks are synchronized. This can
@@ -398,7 +403,7 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 	do {
 		reg = dwc3_readl(dwc, DWC3_DCTL);
 		if (!(reg & DWC3_DCTL_CSFTRST))
-			goto done;
+			break;
 
 		if (DWC3_VER_IS_WITHIN(DWC31, 190A, ANY) || DWC3_IP_IS(DWC32))
 			msleep(20);
@@ -406,10 +411,11 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 			udelay(1);
 	} while (--retries);
 
-	dev_warn(dwc->dev, "DWC3 controller soft reset failed.\n");
-	return -ETIMEDOUT;
+	if (!retries) {
+		dev_warn(dwc->dev, "DWC3 controller soft reset failed.\n");
+		ret = -ETIMEDOUT;
+	}
 
-done:
 	/*
 	 * For DWC_usb31 controller 1.80a and prior, once DCTL.CSFRST bit
 	 * is cleared, we must wait at least 50ms before accessing the PHY
@@ -418,7 +424,9 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 	if (DWC3_VER_IS_WITHIN(DWC31, ANY, 180A))
 		msleep(50);
 
-	return 0;
+	dwc3_soft_reset_done(dwc);
+
+	return ret;
 }
 
 /*
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index d552d86d4e2e..3632323cbf08 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1005,11 +1005,20 @@ struct dwc3_scratchpad_array {
  *		  drd_work so that it does not run during system sleep
  * @pre_run_stop: Notify run stop enable/disable information to glue
  * @post_phy_registration: Called directly after PHY got registered
+ * @soft_reset_prepare: Called before DCTL.CSFTRST or USBCMD.HCRST is set
+ * @soft_reset_asserted: Called right after the reset is asserted
+ * @soft_reset_done: Called once the reset has completed or timed out
+ *
+ * The soft reset ops must not sleep and may be called before the PHYs are
+ * powered on.
  */
 struct dwc3_glue_ops {
 	void	(*pre_set_role)(struct dwc3 *dwc, enum usb_role role);
 	void	(*pre_run_stop)(struct dwc3 *dwc, bool is_on);
 	int	(*post_phy_registration)(struct dwc3 *dwc);
+	void	(*soft_reset_prepare)(struct dwc3 *dwc);
+	void	(*soft_reset_asserted)(struct dwc3 *dwc);
+	void	(*soft_reset_done)(struct dwc3 *dwc);
 };
 
 /**
@@ -1698,6 +1707,24 @@ static inline int dwc3_post_phy_registration(struct dwc3 *dwc)
 	return 0;
 }
 
+static inline void dwc3_soft_reset_prepare(struct dwc3 *dwc)
+{
+	if (dwc->glue_ops && dwc->glue_ops->soft_reset_prepare)
+		dwc->glue_ops->soft_reset_prepare(dwc);
+}
+
+static inline void dwc3_soft_reset_asserted(struct dwc3 *dwc)
+{
+	if (dwc->glue_ops && dwc->glue_ops->soft_reset_asserted)
+		dwc->glue_ops->soft_reset_asserted(dwc);
+}
+
+static inline void dwc3_soft_reset_done(struct dwc3 *dwc)
+{
+	if (dwc->glue_ops && dwc->glue_ops->soft_reset_done)
+		dwc->glue_ops->soft_reset_done(dwc);
+}
+
 #if IS_ENABLED(CONFIG_USB_DWC3_HOST) || IS_ENABLED(CONFIG_USB_DWC3_DUAL_ROLE)
 int dwc3_host_init(struct dwc3 *dwc);
 void dwc3_host_exit(struct dwc3 *dwc);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

