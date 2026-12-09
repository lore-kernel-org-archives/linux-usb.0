Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804771;
	b=usxLSCnlYGuSlIq79mEJ9q/or+fE01xRydiES0q8UQ1dz/yiDvXW1CUqsbV5KcAWR9zg
	 2yqYL1R04fxBZMt1ukT+KNvhuzwcAIJyZ01swijeQpouQ7sbsUjUnDY5sfY4uJNcsAMlV
	 bBMbkNHvIg7vvCgI8RC9BYjuoSIZQPP5ZzZNm5qoivEDvEhxa8aZz9Y2GlHf6chSwK9m3
	 YD47AKzGIgdbgnH3JTeR/dqMpqmV8K1bUSjJktVqQ3QeQuR+SAaxvBE/W7YH7azCO+0QN
	 dTl/KKHJhiWhbdWEUOXudA41oaMlZERrGS7OHJqclVio9F5TrZgK/BOF1O+TZWEX6gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dG4EtuqtNRO8x6Lxgnea1R3ugXvINir+hm+tYGdXb6g=;
	b=DzVjnrvRJALAV4/xHm7O4jXUY74PSBbVuEZAf8ozBbCLVm1dBMd5UKBqYopkkhsjogjN
	 XKi1NxudkP+8oOU7WzPEr1XV37DWLuDxxSWzxolTrnEDVPIGD3doyIaWsUIiI32naWF7w
	 i3bF/MqIjsitAelzv21EqHzaxrklIhsPy6T1i8SCZMjXoxaBYwfIwA5eYmTItWqryVsBP
	 T7tKZ6I34QpIdKYKnjEeRhnRrMS+f6LtlFTIjB51B8E1y+rlNaXSdnLGQHdv7iv/cANlK
	 CMtCkBczDHe55MrqjuLFPSqgfzJxNiwP8Ud6IJ+T9HRD95505N2SWxJowiGfZyxmI7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APFowmWD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9C7606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 08:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APFowmWD
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5545be0390so79693566b.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 00:26:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804769; cv=none;
        d=google.com; s=arc-20260327;
        b=DjTuOQJkMqAQ84OxEnJG3sq5X0t4uiWv9jfZK8nRnJDK4RNskBfBZ8nZSL0YdVabFv
         d8Xf1Um6pE6X6rcCIkrg9lcORQKzEDHZ3MkqOo7TzkV9mlbNI6dDJk7Ja8BSs8j3+RN2
         /JXPi8+GOg12QPl0reaZ9OaqJsInQ71FbAno80BFfqONd4agawk0M1HLMmpI7/PO+SuX
         fbpIN1JlMscBojqnaPY5JU/XjR8kTH0KXzwq7b7RdULhifie1tFIfZfqgt86dPM46VjE
         Q8w0AgHuLomjRervhHv90FtTKBpxxhhE2qi7LHvUxsLHEODGLdBe+OPwFX7+LqhDq3WW
         dTWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dG4EtuqtNRO8x6Lxgnea1R3ugXvINir+hm+tYGdXb6g=;
        fh=8uKnBnH8eoXWJuMCg2gXbSj9USKpq1yEEgiFtC+QS5w=;
        b=DMwtJSkjkolJfqVnb8qhz4pQQfjxSuog5kqeow5sTqxUMAoFO2ikdg/MKq+U+06MXA
         ta+McQGq3JXuPz0ErVFw2o5mMeGbbk01TD+h2Utd1YPXBAt4w6IUYtsRVqASkGGwP069
         DriD/hxCtyU3hDWYbKX1BmGpv7oFe6Miqc177v6C4gKhJq3ImOph2HXj7UJtW7Vp/Fob
         hhBR0cePfZXj2iyp9RC9P0EQZG2rb4oZ4iDhaRDBTT6n0KpU4W3XIz4K6Dkp3xjOSwkk
         jE6ch1S6TgR3jm+DiAOC7Z+RS/XHsaGtsmERjdOArLD2NlRt/Nz7LRGG9vzQVl9Nmnea
         aM3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804769; x=1797409569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dG4EtuqtNRO8x6Lxgnea1R3ugXvINir+hm+tYGdXb6g=;
        b=APFowmWDSrSH0gNp9m+IgKqsMwoQba/18q0oxhLqsd9JBpfcVgf//F61IKwRAi6L3B
         U89duG6GJb/9WZ4Y/uyfbrFmCR4eQsSy3/a93A2L4D+Q56IlUheJMHj4+mxlXgAu3CJ1
         p/EwKkBZs1ajzhC7d5FNCjCq3fJit0WOfbplCD3D8gcNlwgrYef6J7h94h/entA2/ul3
         llnqfc306wGXnc5WBpwuTuGZyh99PaGPdkr7+poFhuTjEnmQ0LIoGda+k6B4DbRWOaPO
         gA6bvr0aSV91U7173AWxSJUNU7aLiVbZ+VLOmSP5ESXnTLVLqrUFquZDJUbOiFmXzi8L
         +qiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804769; x=1797409569;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dG4EtuqtNRO8x6Lxgnea1R3ugXvINir+hm+tYGdXb6g=;
        b=OwFL4RfamTuA6vimdEw3qf6kN7B7mFD68Xzv1ohu05znaiXsEy+rrHQ2t1rL1sC1vS
         ny/ogfMv5kIZQ1ZJet/absOG6HTEGGlS0HiLgrlABKch6QgV1aqDc707erkZkT6lZzDt
         REYgxUxoNNay1gx7m4n5yk1sSUHETVUrULX7nNDFbwSOHVrX94MCSbqtxFUVR1mkB+4O
         3v2b24KEO4WSafry5Ic/PCkacw6arjRC/HHgMT61+UZKlZV/iY2/iQZFZqOjUJAYPZm9
         z77594FeFjYDNknCK48mhYaRkRtiAHFK2ip95Ib0sWiSRJSCHNFLnZsvWTmI4D+Tw/vr
         OsUQ==
X-Forwarded-Encrypted: i=1; AL+hErGr0rA8WRtVqjMuICZNBm8JfDajNBAWB1SceXO6ECIfkVUsOV9I0m3Y96uY5k2jC3/QSh3Yoe4/56c=@vger.kernel.org
X-Gm-Message-State: AB4q+uERuIF1uZ+duLlpohIzwfc+EIOCUiSwKa3OzVVG7Fe+gqlfWOMB
	aHtf7BIrAy8nQ2vita1nHg0HThds/OoH0ZSjmY16hlPVfzzyb+mfc06YZIn28nUPWwDFJAFYyVZ
	b5kf1mByOI6AlDJiH1ih6qLg4tqMavTg=
X-Gm-Gg: AZFdTZc+Xk5UbWzfqGm+3ATX/NbCWi4ugn5zKiLlPeutyQofFZ51/0apS0fzc1nTvby
	MOLfbRXABfCi/RM5Ul32Mz2M8z4mOc3ve5FqLg2PQkeizeZ6JOe3+wTM89yXGiH/vpLIbtDFZez
	XA3+1Q92i6qOZpGQJGmOlaBP5j+/rJQM0WWEiThmWA6SIcdtLjD3B4RKIP60NFuwkxSOCk13Erp
	1CiQVLRMdXEUbs9allzK53tYed9hL2P/mbNMittJtPG8JNic1OK37dszVzaIwcZ3oE7DDKQ4U1H
	aKLrKC4ylXWJfS3XTrZKsT6WValSBOAPqXkiuDoQRQ7yekdf3ntw2h0Saac7xMePs5/xGIcxHwL
	uPnCJPl/+mU7LjdJafeH674dlKwFsteTWWUgY2Ho/FBDmGTKlrw+h7D2k3rY=
X-Received: by 2002:a17:906:4fc5:b0:c55:90dd:4ab9 with SMTP id
 a640c23a62f3a-c55961d4093mr151551566b.5.1796804768678; Wed, 09 Dec 2026
 00:26:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:26:07 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
Date: Wed, 9 Dec 2026 00:26:07 -0800
X-Gm-Features: Aa3M54ospfASUhubSzkl3VA25gcG4OZRUEv7YqeWcKvndN0cOuyiFVRBVtsC6Ag
Message-ID: <CA+7HbhLdsoHxnpHi-uQamO0CghvNT3hvzM1+TnrsR_LTJv=eGg@mail.gmail.com>
Subject: [RFC PATCH v2] usb: dwc3: unwind retained host PHY resume failures
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The retained host resume path ignores PHY runtime-PM get errors, so it
can report success after a provider fails to resume.

Report the first error and balance previously acquired PHY references.
Restore the USB2 low-power register bits before releasing references
and wait the same 5-6 ms used by retained host suspend. Use synchronous
puts so their runtime PM operations are attempted before the error
is returned. The generic PHY helper already balances the failing get.

Fixes: bcb128777af5 ("usb: dwc3: core: Suspend PHYs on runtime suspend
in host mode")
Signed-off-by: George Neacsu <geocausa@gmail.com>

---
Changes since RFC v1:
- Restore the controller state and let it settle before PHY puts.
- Use synchronous PHY puts; preserve the original resume error.
- Add the Fixes tag.

Checked with an ARM64 warnings-as-errors build and an offline fixture
covering failure propagation, register and reference rollback order,
and the settle delay. Hardware and provider removal races not tested.

SP11 reference: my 7.3.0-sp11-ultimate2+ daily kernel also carries
separate DWC3 suspend recovery and Qualcomm wrapper changes. The live
SP11 Device Tree has neither USB2 quirk involved in the review finding.
In the retained journal for the daily boot entry (12 boots, two recorded
suspend exits), I found no matching USB PHY resume errors. This describes
the daily setup, not a hardware test of the v2 rollback path.

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 372737f47..2c1fc0ca9 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2617,11 +2617,93 @@ static int dwc3_suspend_common(struct dwc3
*dwc, pm_message_t msg)
 	return 0;
 }

+static int dwc3_phy_runtime_get(struct phy *phy)
+{
+	int ret;
+
+	if (!phy || !pm_runtime_enabled(&phy->dev))
+		return 0;
+
+	ret = phy_pm_runtime_get_sync(phy);
+	if (ret < 0)
+		return ret;
+
+	/* Distinguish an acquired reference from a PHY without runtime PM. */
+	return 1;
+}
+
+static int dwc3_host_runtime_resume(struct dwc3 *dwc)
+{
+	unsigned long usb2_refs = 0, usb3_refs = 0;
+	u32 saved[DWC3_USB2_MAX_PORTS];
+	u32 mask = 0;
+	u32 reg;
+	int ret, i;
+
+	if (dwc->dis_u2_susphy_quirk)
+		mask |= DWC3_GUSB2PHYCFG_SUSPHY;
+	if (dwc->dis_enblslpm_quirk)
+		mask |= DWC3_GUSB2PHYCFG_ENBLSLPM;
+
+	/* Restore the bits that suspend changed before getting the PHYs. */
+	for (i = 0; i < dwc->num_usb2_ports; i++) {
+		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
+		saved[i] = reg & mask;
+		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg & ~mask);
+	}
+
+	for (i = 0; i < dwc->num_usb2_ports; i++) {
+		ret = dwc3_phy_runtime_get(dwc->usb2_generic_phy[i]);
+		if (ret < 0) {
+			dev_err(dwc->dev, "failed to resume USB2 PHY %d: %d\n", i, ret);
+			goto restore;
+		}
+		if (ret)
+			usb2_refs |= BIT(i);
+	}
+
+	for (i = 0; i < dwc->num_usb3_ports; i++) {
+		ret = dwc3_phy_runtime_get(dwc->usb3_generic_phy[i]);
+		if (ret < 0) {
+			dev_err(dwc->dev, "failed to resume USB3 PHY %d: %d\n", i, ret);
+			goto restore;
+		}
+		if (ret)
+			usb3_refs |= BIT(i);
+	}
+
+	return 0;
+
+restore:
+	/*
+	 * Set the controller back to its suspended state before allowing any
+	 * PHY whose reference we acquired to suspend. Match the delay in
+	 * dwc3_suspend_common() for the affected USB2 PHYs.
+	 */
+	if (mask && dwc->num_usb2_ports) {
+		for (i = dwc->num_usb2_ports; i > 0; i--) {
+			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i - 1));
+			reg = (reg & ~mask) | saved[i - 1];
+			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i - 1), reg);
+		}
+
+		usleep_range(5000, 6000);
+	}
+
+	/* The failing get is already balanced by the generic PHY helper. */
+	for (i = dwc->num_usb3_ports; i > 0; i--)
+		if (usb3_refs & BIT(i - 1))
+			phy_pm_runtime_put_sync(dwc->usb3_generic_phy[i - 1]);
+	for (i = dwc->num_usb2_ports; i > 0; i--)
+		if (usb2_refs & BIT(i - 1))
+			phy_pm_runtime_put_sync(dwc->usb2_generic_phy[i - 1]);
+
+	return ret;
+}
+
 static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
 {
 	int		ret;
-	u32		reg;
-	int		i;

 	switch (dwc->current_dr_role) {
 	case DWC3_GCTL_PRTCAP_DEVICE:
@@ -2641,22 +2723,9 @@ static int dwc3_resume_common(struct dwc3 *dwc,
pm_message_t msg)
 			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
 			break;
 		}
-		/* Restore GUSB2PHYCFG bits that were modified in suspend */
-		for (i = 0; i < dwc->num_usb2_ports; i++) {
-			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
-			if (dwc->dis_u2_susphy_quirk)
-				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;
-
-			if (dwc->dis_enblslpm_quirk)
-				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;
-
-			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
-		}
-
-		for (i = 0; i < dwc->num_usb2_ports; i++)
-			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
-		for (i = 0; i < dwc->num_usb3_ports; i++)
-			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
+		ret = dwc3_host_runtime_resume(dwc);
+		if (ret)
+			return ret;
 		break;
 	case DWC3_GCTL_PRTCAP_OTG:
 		/* nothing to do on runtime_resume */
