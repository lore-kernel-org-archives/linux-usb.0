Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661290;
	b=2KD0cyiJtjZ9hRlJImpNulYrvk8qsW/yQFpgDBoRcCRjMe0trPqMZ5hHWGkMwf0cJ7la
	 O7r6P1lAU9JyWr1QIRI6qH1RZ4oCUo9cgETkly5adWFG+WvWqHIrwbUZ20t0fYQeshtXl
	 dHRidDB/5ckkWJSOYsvc91PaKtUyytm0F/MfivviJ3uj7NQ86r0TJetZmnfehgfWvVpDf
	 dTRfM+mXUTm7gKs/iPhzCgByBmqj6CAdW3lIawJXLRp6tIzLn/ZLTe0cr0SQj9RXx/Ql9
	 8vrzWHn81PDpNZO109zSd15JawvirFniCQCsankNS4RCGf6nSNN3Rg+VMneP1AWySVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
	b=XM+a0pVHe6YJVWCoaUCc43CulhsaO9Zoy1MSrReEFlz6Qo++fcvyrcr4TgPds7QmPIee
	 3PkCvT2Zl0sgv9HKJiyJWtRQ0np7vPd6jHDMBDxI7KLUq5NvvZuGn0Zs24cO22Xws09u3
	 dGAomDrIupq+GnENm4q79+DD41KAPe7CRko9dN/yokHocCuOaI62G7Hd63nrAZLceKCpY
	 sYs9aZm+cryOxcn7sDn+nV2wta5fTWQPy5iYrmXCC8GNp3jwgFe5o7Nwl9+dUQXcS9AwC
	 twXC/ieQ6hBq2edJyssahUX9BPHZ8R9P9p1iIbzNkayBdgYpLfLkbgcWqEF84uWPMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E2wmS+l1;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434D8606A69A
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434D8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E2wmS+l1
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138f05715so2813154a12.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 22:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661290; x=1798266090; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
        b=E2wmS+l1EtEVCR20bLvx7PqIJC+2yW8D5ZTli6hHw+aWkuqMftzRnZdI+576czeW71
         74GMfOZ29+eg76YcJZYCSjam58exBObXKeIyI+reGhIIVLDHFF1f6Kc40z6rZ+vG7voI
         t/t/2FHDQ3mo7Xb+zzUhTnusxYjHwsWRuMBAoKYfsGOwFDImmPBYS0JGxqJDty6RtTgm
         klY9KDc5fsdO020bnvRBkpGmDvkjio+xVNcfROs/LSu5P+sEnVX6LB1NWECSxcuyn348
         pfR49zP8HdqGpM5u+3JxXqJ+uTasq66vqefowjdTfU1235CPTSJzFhijZWp+3uelja1k
         4nbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661290; x=1798266090;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANQnqLYJ6lwx/Vvls3e8zREVISpmmRaynlBj8G2fGcQ=;
        b=a3Xyt0Abj4NFxR5SmwhtrEUyCA0xnOAaKkpL9GVYaPSqIQxAYzzRr4XsvJf36yfdIa
         Rn8U1Qm8JK1NAShwX6T6wka+tYCLOlXduhZyz6lvnr6rEchn5ti5xGxTRlBhg8N49PE2
         YNgphxR90zGOyMqzVdedPQTukB5xxle3osGQ0/lQrDkAxd7BRA8dyyHl0WFvtEDW5iTe
         o1v/VQ+intX0X99rOxz1JrxLZ0ORTUncm3bOf8uL/s4zpQ7FbyBo0roLtJTersmXnEZt
         Mk92kWdzj2NqF07sSNPIOFaeqskFR6JY9v7Ch4nMh+d1jrGf7d9bfBLgkc8wYWvTx41L
         As4w==
X-Forwarded-Encrypted: i=1; AL+hErFKdNH4JwhbmLGtUfQnDpjyua0ZCn+DU8wWYvydRum6D4vY1kV/LbvfZH7suyC1Wn6zmVne4AYc5rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPMudVI4RNUyooXMwnKrFIkq57hh+39THS+lmRg4Ed8fLl4PBn
	ox037RGD1W6EmJ4KeNbD/y9DPWUEdAk0C96+2lEwXQhYDDD2HgyI8d/Cm49WFum1vxmMEOjaayN
	ObSoO6226uT8HxfR7wA==
X-Received: from pfbi17-n2.prod.google.com ([2002:a05:6a00:a511:20b0:89f:d3bc:a1ad])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:28c5:b0:8e2:de49:804d with SMTP id d2e1a72fcca58-8f2460a2d55mr606344b3a.31.1797661289568;
 Fri, 18 Dec 2026 22:21:29 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:20 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2610; i=rdbabiera@google.com;
 h=from:subject; bh=/ciwnCP/qKzPz9hSQzP2h8lW2WzVDZPg12N9cbyEbRQ=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGIDmzNq5B/bbW7gv8fmlSrm+d3FT5H1S0+yq1Pbx
 IvWF9U6SlkYxLgYZMUUWbhLLkmfCt/rwGFVvABmDisTyBAGLk4BmMjVawz/A3fPCzc+9oi5j7n/
 oLXRbg9ttwf7qiJfrvOcVnbPzGVlMCPDT/5ZR/bd/W1++I/SAsW99tt43YXEC1PrlDO0zcIjP7p wAwA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-13-rdbabiera@google.com>
Subject: [PATCH 4/7] usb: dwc3: Split out and export dwc3_enable_usb3_susphy()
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

A glue driver may need to control the usb3 phy suspend without
touching the usb2 phy, for example to keep the usb3 phy out of suspend
across a soft reset. Split the usb3 part out of dwc3_enable_susphy()
and export it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/core.c | 22 +++++++++++++++++++++-
 drivers/usb/dwc3/glue.h | 10 ++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 504f266f1af4..f9bd11cb851e 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -125,7 +125,7 @@ static int dwc3_get_dr_mode(struct dwc3 *dwc)
 	return 0;
 }
 
-static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
+static void __dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable)
 {
 	u32 reg;
 	int i;
@@ -141,6 +141,20 @@ static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 
 		dwc3_writel(dwc, DWC3_GUSB3PIPECTL(i), reg);
 	}
+}
+
+void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable)
+{
+	guard(spinlock_irqsave)(&dwc->lock);
+
+	__dwc3_enable_usb3_susphy(dwc, enable);
+}
+EXPORT_SYMBOL_GPL(dwc3_enable_usb3_susphy);
+
+static void dwc3_enable_usb2_susphy(struct dwc3 *dwc, bool enable)
+{
+	u32 reg;
+	int i;
 
 	for (i = 0; i < dwc->num_usb2_ports; i++) {
 		reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
@@ -153,6 +167,12 @@ static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 	}
 }
 
+static void __dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
+{
+	__dwc3_enable_usb3_susphy(dwc, enable);
+	dwc3_enable_usb2_susphy(dwc, enable);
+}
+
 void dwc3_enable_susphy(struct dwc3 *dwc, bool enable)
 {
 	guard(spinlock_irqsave)(&dwc->lock);
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index a3c8d339f050..73c60525e74c 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -163,6 +163,16 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
  */
 void dwc3_enable_susphy(struct dwc3 *dwc, bool enable);
 
+/**
+ * dwc3_enable_usb3_susphy - Control SUSPHY for all USB3 ports
+ * @dwc: Pointer to DWC3 controller context
+ * @enable: True to enable SUSPHY, false to disable
+ *
+ * Enables or disables the USB3 PHY SUSPEND for all available ports.
+ * It takes dwc->lock internally.
+ */
+void dwc3_enable_usb3_susphy(struct dwc3 *dwc, bool enable);
+
 /**
  * dwc3_set_prtcap - Set the USB controller PRTCAP mode
  * @dwc: Pointer to DWC3 controller context
-- 
2.98.0.rc1.299.g237ac43ce3-goog

