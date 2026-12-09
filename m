Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777141;
	b=ixCsFhIhASwmU2bUaiTcClyUhWloHvrd9bXb9dDh8EDd+1LKg5FFMlaYAguKQj3vhfLQ
	 HpDiyM87VQ0/w97mdgZ0QQvwrcogEkxWVDNNY0OZ9lZnCUelXfA6v+3w1//RKJQCB/xKD
	 7u6Sqrpt4F+QK3RJJABlr3C9avnog19ec/uBHVPc0CUA9HeFhFB2UnPlYI/CEIERsTYPs
	 Rpx8FMz/nf7QiKet7/wQAJ6MgU/uFtVwqWiTSsZY7b93buo0BklZ3CU9ZaEyx5Xw4RdI6
	 IsWHs8rY34B61xD6T0Mf7YIloApVLX0/0H4PbvNmn1tiYiippa4qBeVIYnMY7pshhqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=evzNR7uVghEa2s5BWGCx2KNrX928g0r/sHyfnqSigeE=;
	b=E6+Ml3dkNHyd7nJ12bIZMdv2JTImLSD0arOQDpLAkes/7R0Aa6Ovs1i+JETnfssm2vhR
	 QfStI8mnu0G/5D0SbbV+oufo7322leqUAs5iIz+ctXwjvBbwTzKI2nAHww6ofmuHaXtpd
	 I3pQpkH1NzfkGRgGLppVV2sEzn1KtoYHqeF9qnBUz4erHVB2+pA1dkEKlVqxE1p/BaXvI
	 lnfIqTGOidAzmq0G2+u8HaeqgUNaGCtutZILew6OHt5Bct7wfRJzhfkjrJautGvvKIRg7
	 7/1zdJcmJgXitpCUFJwnOsVWWxFc/mOEuILSh7Ejsxs77jPP8CEDY9XybwP7aUcuxHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hDY63/pf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D46606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 00:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDY63/pf
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso427881a12.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 16:45:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796777139; cv=none;
        d=google.com; s=arc-20260327;
        b=UNYcUF8AFj/q7QPQv/0B+cDASpvOnJflI7POHaLAWeQcFo9l2psl+TE9Cg5fg09v/l
         9Fwo89bzZxDQ+9ZkgiJA08FnIlf+7jHTIAbKoipBWRGAEs7+6yCNflW1tOw9/jsw6dRf
         qe/OCBboDGCatXKogYSvu3j8zdAMJglyY7Q/VxaqmdiORh3TKlqFUfwbETYLc37L2S21
         S58J5BUGL0dUFgEJmL8yIaeM53xWQDdZYkkUPC1FviHBS3vA+ChZ0QEA5eVKxLbtca/Z
         52/EiHBET/8PVEiHmaDIWLTKJTLi/ndCT0pojqhAVzDndQCJ0F5F3+CaQ3OaDhWY2QvG
         9Lkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=evzNR7uVghEa2s5BWGCx2KNrX928g0r/sHyfnqSigeE=;
        fh=eiBjCtGXsOLMOvBmMEdOSa71T4funf9hvJ9QyoC8zAo=;
        b=px9xw8BnauOwtIvpOEP0rpfLlL4ADZAjmcmh2N1urWhaz5acjcpVhZ8uqjER9d3yDE
         DJTlgS4Ge9wkapInIc/sQ+ZQ9nUPie5KC+PkLID0WCYSIgaqIC3m7etjwso4CuTttvSH
         aTurcF74V0UpO6X7wHMGMEffXVk2+c3U4Dqbt8+q1AMW2wyXljvlIJP/Xr3gpmjPcM34
         olhCiwmFhGG5f4G5yT553iSr6cBXp98JTA6DPyvqJPzFbd+g5lr8CKEmnyjFo18my2ka
         ivngFdMfNHjTsFvYubP32h9XmTbwEh/SLjZC5iwQjhRpm7F6Tx1WBNNTEIiCvopQs97o
         Lmdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796777139; x=1797381939; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=evzNR7uVghEa2s5BWGCx2KNrX928g0r/sHyfnqSigeE=;
        b=hDY63/pfVTEFAYflRfLEGsfQK7/tgTLf7OS7iv7eA61cTxYCFh1mZ4McVUl4lMowTF
         OA18a6HSzr+aUJsdG7YabxWpdlKcaEB7mqpWUaYPHE4V6Gr6Xj9/VtqM6vzf6c29VAIW
         DypDcSXfMKcuVmLnDTAafDmnZDCHJqke6BeVkvaEmfYj7ncy9ASboBuJrkkhxzTROLBh
         bLbyYbkD/+wc6t5Pg8UH7hgQMAhfAXa7zflPvNx1q9bu4to0j2roQvtQdCukJLs12O42
         IbpitvWZTdrl/rXPmYKC2vLWJES8z1S6ePZ74AUMVy8RsZhmfZeaIiL7oh1q/Z9uhWd8
         iaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777139; x=1797381939;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=evzNR7uVghEa2s5BWGCx2KNrX928g0r/sHyfnqSigeE=;
        b=jgbftNwsCa72En8MwkIVrF7eMaU5NZeejQSP71lrP1VUim5j8krCSeeVf4gRvJ47MB
         sVWs6f2EfHYX4uIFYox6k6zvwGKTKXo+R/8uKyOCAwoa9lIoAvCmfNca7ldk8SRtLvMy
         pep63cHBYMJNQr0A059jk0U6nNFnxr22IM+oEDIsXL2zcLT1mwcB1obu1Dg9f7crpJGi
         vYXY7/Yf5tgrbLQWrAaJc6m0yqYCE4+VPlRH3O25D/RWDxPvxs1M5wz3OCiNH9TOxGA4
         sjnRUo7dgtescIexMVUECy8LtDzpwMrH0wtSAchj7NNIlQbHhgeGxD/+xRvniWkq2sy7
         twkg==
X-Forwarded-Encrypted: i=1; AL+hErFb0D9REIJSZU0b6pLxoeb/9sx3HXTEx/LShn3HaRwvaLHaXRYJxA8ASa9p8PLrUbUobec+uKxS+Us=@vger.kernel.org
X-Gm-Message-State: APuU4Z84gVcUVL7CIc20Wrn3zDHfzxtc+lYEaiweceX+y2PZiVV+mdmd
	yCfM+/nNQJIkKBJTIdEnAKZkTrPp8vrm1q+o3f6tfmyo4Bbenk3MXqEu5kx1swVW9ANq6tWSEJ4
	IE7DekeJ6OideFg+PNyOkdqU8K9lwVgA=
X-Gm-Gg: AZFdTZfk+KWqkXSiJENixb25jueyNKb/EknXBTSv2+OraIik/iFFp8axeowkAKQd8NJ
	yDftWZJsa41Ha7orC2kjtNnl8hV++sMQnd0nA0a5sHLxq1cZ6FMnN4NK6olwhT+edSbFGhfZecp
	h+tVbd7qoER09X//cpcf619PYqziKmiOrFjwd8OFUc1A+xb8ASK92e3HBxFlINx+Q8DxP9D6RWT
	Q4iRe/y2IroOb1t0oFmFw2v01Q0UsCpup327WA/0jXHnqMlCQEPyRPyvKVTqvIpxkUQPvvyx1Ye
	8U0gVLre4zuRv7vr2mT2SePPTr3L6Gc7vSEhmluvB8a/c8dww8zD+7wYP+mwDDcG8o8NriJgSSN
	zjMj6mkC7tTiJw3iMzeGZTvShpCOKLMbMyJKJ
X-Received: by 2002:a17:906:ef01:b0:c54:a70a:a718 with SMTP id
 a640c23a62f3a-c55962417e0mr88312066b.46.1796777139283; Tue, 08 Dec 2026
 16:45:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 16:45:38 -0800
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
Date: Tue, 8 Dec 2026 16:45:38 -0800
X-Gm-Features: Aa3M54oQYIRnp19ukcqubR18KS0r8qpIYL2Fei8OFSFi_6v_F_T9n_0wIa1dxO4
Message-ID: <CA+7HbhLcPPGAiUwjTVO_z9NhO-N3NViYk26+YsdhRZ548o3Q=g@mail.gmail.com>
Subject: [RFC PATCH] usb: dwc3: unwind retained host PHY resume failures
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Thinh,

The retained host resume path ignores errors while taking runtime PM
references for its PHYs. If a provider fails, the core can report a
successful resume even though some PHYs are not usable.

Stop at the first failure and release earlier successful PHY references
in reverse order. The generic PHY helper already balances the failing
get. Restore just the USB2 register bits changed by this attempt so an
error does not leave the pre-resume low-power state partly undone.
Preserve optional and runtime-PM-disabled PHYs and the full-reinit
path.

The DWC3 core built on ARM64 with W=1 and warnings treated as errors.
An offline source-extracted fixture checked failure ordering, reference
balance and register restoration; it did not exercise physical hardware.

I also checked that the patch applies to mainline
b83b037f934ea2bca81cc159e11e6814bb435ac7. The ARM64 build and failure
fixture used a separate linux-next integration. Does this look like
the right place to unwind the retained host resume?

Thanks,
George

---
diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2617,11 +2617,96 @@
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
+static int dwc3_host_phy_runtime_resume(struct dwc3 *dwc)
+{
+	unsigned long usb2_refs = 0, usb3_refs = 0;
+	int ret, i;
+
+	for (i = 0; i < dwc->num_usb2_ports; i++) {
+		ret = dwc3_phy_runtime_get(dwc->usb2_generic_phy[i]);
+		if (ret < 0) {
+			dev_err(dwc->dev, "failed to resume USB2 PHY %d: %d\n", i, ret);
+			goto put_refs;
+		}
+		if (ret)
+			usb2_refs |= BIT(i);
+	}
+
+	for (i = 0; i < dwc->num_usb3_ports; i++) {
+		ret = dwc3_phy_runtime_get(dwc->usb3_generic_phy[i]);
+		if (ret < 0) {
+			dev_err(dwc->dev, "failed to resume USB3 PHY %d: %d\n", i, ret);
+			goto put_refs;
+		}
+		if (ret)
+			usb3_refs |= BIT(i);
+	}
+
+	return 0;
+
+put_refs:
+	/* The failing get is already balanced by phy_pm_runtime_get_sync(). */
+	for (i = dwc->num_usb3_ports; i > 0; i--)
+		if (usb3_refs & BIT(i - 1))
+			phy_pm_runtime_put(dwc->usb3_generic_phy[i - 1]);
+	for (i = dwc->num_usb2_ports; i > 0; i--)
+		if (usb2_refs & BIT(i - 1))
+			phy_pm_runtime_put(dwc->usb2_generic_phy[i - 1]);
+
+	return ret;
+}
+
+static int dwc3_host_runtime_resume(struct dwc3 *dwc)
+{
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
+	ret = dwc3_host_phy_runtime_resume(dwc);
+	if (!ret || !mask)
+		return ret;
+
+	/* On failure restore only the bits this attempt could have changed. */
+	for (i = dwc->num_usb2_ports; i > 0; i--) {
+		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i - 1));
+		reg = (reg & ~mask) | saved[i - 1];
+		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i - 1), reg);
+	}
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
@@ -2641,22 +2726,9 @@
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
