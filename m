Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074444;
	b=F5Q67/8LW0x55JzPNuQy9CNvLvgztEfz6/QFI1e0iSIrUC+2navmcEPTuFEexQMty1Qm
	 zWVk1p361Y/y9pcep9eSdeLaPeieva2Ii01Pb4Y0EqRNvlEvqGQZGTG/vhn5zaYG0geu6
	 hftpfI/dJsB3IPtqfhZhDJWn1W0sQXwsSlbwYJtl1i7lTf7tTl7AhitTJBnpFiQKd7T9L
	 RWU+5pUVDwnj5T1zWAQJjFsacBVeaYjg+eWo5arJ071pHxnFgzyhnB4zu4CH6R78BhUzf
	 56kLEkCeKiZoXvuRj96HlZkjN8lVrZgWNExwOM7x1iJeUyJm+VPMz4D2/g/LGZVhWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=uuf9C/G67yPADsonWCNsTEYC0zlzHIrIo1tDYAz/r6I=;
	b=H1t/4tYr1q20UC52Mc+EekSnfpVpc86BAM8BLz+p3EOXEx/gT6LQWKZVYYnHkpElLySO
	 kZNlfrex8fMDmu96XsgsQLWW8JZDONb9E3k/cthUCNWp2ZjHMIMf9qQDIKFDtyEsfmO5F
	 QRkt1UBXYRUedrnoz/CA3tnHIqDfiBoY48OloZ/o4dNZKerrrvLYm+GJDAsV1GHyxFSdp
	 Fb4BpjvLzJbQeg2hQWTYv45MP2Z+wh3IKriJDXlQowjGbgd8WvdaewLv0TA0CaaJlQAKq
	 t3Iztc+J7o38y/LVZcg7KUQgXK1uxooFKfvV8HPnBHVMChwYyEa8byiz3egwKGqdMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xulT+AmG;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2264C606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2264C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xulT+AmG
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so768436b3a.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074443; x=1797679243; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uuf9C/G67yPADsonWCNsTEYC0zlzHIrIo1tDYAz/r6I=;
        b=xulT+AmGeJUTvFeIrr0BvxotNemLQEm814lBgB8/p7KbvKoaoCXHKe3wZSaXWXZ480
         l2i0dYmHFIiD2dqr7/+UWrtkDlPWuXXwT3EGgLI0VFP/eNnqpjZ9ZmZAn/Go62oKtdFX
         fXYMbEZjvHvyC9xZX1Y0Wni6+y+zadT//9XrDofioCGgz2uboGPH1QhY6cCM0lMDIBMM
         1CaImT3xYpi7MUuknV/eaXPA2NZS8djtzQ/zLn/EVPtqHPEAnJ3FwkEpv7xFipyslwsY
         +37CW56irYVRxRi2WD7AevrSQAqTPl5W5HnmvqKMgmztauYvoQr0ajyLNnTl/EE9q/Zx
         7ifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074443; x=1797679243;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uuf9C/G67yPADsonWCNsTEYC0zlzHIrIo1tDYAz/r6I=;
        b=WshsQ3i6zU2lckIflWlA6XMnSc6IzZ468cTWPe3zQHA/UC7LokenQ1Cxz2F7Ih4Ufw
         zuPMzBg2QTfLyyJo2KGwsNxpH01vxVZCbRE8lnLJQnDjQeRTpfIwVFw2W+ceoQkz0bab
         atpezByOF9KMyKUALfAAfw+PwaakRokTAPgqGEMAXR41rozirzE/9DwV3HwwppUpetSg
         xaMRvPn0jz4q4GzIFlgkjZT7Tl9U3Di/4ob1qFu7m7a7iukXpFN6yKDV2AbGf5XQrXH8
         VeotPDQUbhqwZ2+oyGXm3zBap/rAv3dA5HjGXex61WqRhqwUOq2LB4/Ugq0DkjZFW8/Z
         IkQQ==
X-Forwarded-Encrypted: i=1; AL+hErFPHEj+EgqDqr8YaDUCAUpef2Ku1K2HcYAYZeB4+67oNbCyc0nT1XJubVYVCVXywl8Xadx7cJn3tWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj8uRtH8ZqpZVWnGlpMDApKINPnl/8GzxAWqAipOeQZRDMcfoS
	p1K44Hc+v4++nlqhiApXXR0DFLvn348eIjk5Y6+Yb7W80LyIzKO6PS1Y
X-Gm-Gg: AZFdTZeo6jWsZud1gO8AziH6Yy0L4gmEWsIAFdIj9ORqilYl9l23brA2gZnik/r5taJ
	GabQPZju26lJbzVmYRNiwGNeK+yphextdgb4IjkUkoRr5OiFttBB+EFr2vTw0pAOAtz8MlKga0+
	dSGsyKpA10bYAtfSQV9iK+RUM6SWPMdT+SweejoRX3P3zST8Iw48iT2Xt0Z+noNxCSU120hloND
	o+vha6NI9MYiLG4xkzUyfbMDykRvA9CSBrRQK2EROjVnOxLRjFgBu5cTE46s1JALRer+w6ldW89
	zd+Rst019OHtlwCwzdk34U8ws3Cq3I9gMQGA1KcFLOMcq6k0Q2qedvrrpUs0KNcnECEWWelkY+v
	9psC2WHtfUZacOJWbXmwNnPhA8HMabWGw1MzyUVcw4oWfWPIjWjj6VqOu+QCthWxEhzWVmcDi+h
	Z2k4vizxu+hWWmz9VX8dzVtcPesEjK3WR5+0wY0CifRYZ7LP4HXddBzsClEVIrVd+wNzCwxjvsg
	cpd+vV31Qm6FJZr9wCjtCIesPOyus1nz5Ovup5IujkfnSKATdRbEkw46d8PEClKHCh2KSxWnTKr
	fGq2Mt64gqCELyyl7OIaj+mVrSgQrfMlQnMuVhIsAIYDbO4+xy0zhbm9NjM=
X-Received: by 2002:a05:6a00:4507:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e983e39274mr1168211b3a.35.1797074443204;
        Sat, 12 Dec 2026 03:20:43 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fee7dsm89115b3a.5.2026.12.12.03.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:20:42 -0800 (PST)
Message-ID: <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:31 +0500
Subject: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY for
 each PD session
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

The PD PHY is enabled once, in qcom_pmic_typec_pdphy_start(), and is
never reset for a new PD session. After a Hard Reset that follows an
unanswered Soft_Reset, the PHY on PM8150B receives nothing: no msg-rx and
no msg-rx-discarded interrupt while the source re-sends
Source_Capabilities, so the next Hard Reset fails as well and the port
stays at 5V.

The downstream driver re-initialises the PHY at every attach
(pd_phy_open() from usbpd_startup_common()). Do the same when TCPM turns
RX on after it was off, which it does at attach and after a Hard Reset.
TCPM also re-enables RX within a live session, for instance after
accepting a Soft_Reset; track the RX state, so that does not reset the
PHY. Keep the PHY interrupts disabled and the Hard Reset work flushed
across the reset, and hand the RX buffer back before the interrupts are,
as pd_phy_open() does.

With this the same sequence negotiates 9V after the first Hard Reset
(Xiaomi Pad 6, Apple 30W adapter).

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
v2: reset only on RX off -> on, with the PHY interrupts disabled and
    reset_work flushed; hand the RX buffer back before re-enabling them.

 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 52 +++++++++++++++++--
 1 file changed, 49 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 35c30b2..56c286e 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -101,6 +101,7 @@ struct pmic_typec_pdphy {
 	struct work_struct		receive_work;
 	struct regulator		*vdd_pdphy;
 	spinlock_t			lock;		/* Register atomicity */
+	bool				rx_on;
 };
 
 static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_pdphy)
@@ -405,10 +406,11 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy);
+
+static int qcom_pmic_typec_pdphy_write_rx_ack(struct pmic_typec_pdphy *pmic_typec_pdphy,
+					      bool on)
 {
-	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
-	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
 	unsigned long flags;
 	int ret;
 
@@ -419,6 +421,49 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 
 	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
 
+	return ret;
+}
+
+/*
+ * Start a PD session from a freshly reset PHY, as the downstream driver does
+ * on every attach (pd_phy_open()): after a Hard Reset the PHY may otherwise
+ * receive nothing at all. Keep its interrupts and the Hard Reset work out of
+ * the way meanwhile, and hand the RX buffer to the PHY before they are back.
+ */
+static int qcom_pmic_typec_pdphy_restart(struct pmic_typec_pdphy *pmic_typec_pdphy)
+{
+	int i, ret;
+
+	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
+		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
+
+	flush_work(&pmic_typec_pdphy->reset_work);
+
+	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+	if (!ret)
+		ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, true);
+
+	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
+		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
+
+	return ret;
+}
+
+static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
+{
+	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
+	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
+	int ret;
+
+	/* TCPM also enables RX within a session, e.g. after a Soft_Reset */
+	if (on && !pmic_typec_pdphy->rx_on)
+		ret = qcom_pmic_typec_pdphy_restart(pmic_typec_pdphy);
+	else
+		ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, on);
+
+	if (!ret)
+		pmic_typec_pdphy->rx_on = on;
+
 	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
 
 	return ret;
@@ -520,6 +565,7 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 		return ret;
 
 	pmic_typec_pdphy->tcpm_port = tcpm_port;
+	pmic_typec_pdphy->rx_on = false;
 
 	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
 	if (ret)
-- 
2.56.1
