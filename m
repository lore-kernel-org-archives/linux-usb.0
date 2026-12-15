Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347411;
	b=15TU62iYP1dTZMaz6WtjnSGSY7wlIxT6q1KaL57iVdLz6c+zjFj/WNVitPCYw7DdkhL1
	 3d72oYI5JzoIVHDjv1bnDMwvwClDFeXgn7U7f3V01/MDf4PVFswNNhZj4JQE70x7ELeNT
	 K4kNb8xaKR6IxaMNmrKCqMCpuuUKkvrdfPBPsyehJAwjeowKVD/wtm6D6+0TAhjo7qLV+
	 sejKdMzGL2e/vkr77issLyy/dauywJFiABcr6NHsZdDDk1RFxBtZOwadjA4OkCa+9tJde
	 PtR+xMd1pJYRqCqiiwIhxunroDG8wrA6lEYJbtcS6c4hXuyNYHMLf7l/0S7I9H2S2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=8W/JEEHRtvmGAzSPs9SQYlpuMAXQflgDYhGZht0PR3Y=;
	b=pveJ11+OAscvHoYhH+/RYKGCuXqrfA9gy+3aXixa3hiiqzc9w1hfRIelcy3KHM/TLhm3
	 l017EjtlFquN72BJMg7RA8MMcj2szlUJK+HVTu+7XX7OqXtP1b64SG0S8HUACyXEPkcmm
	 kZ560fpuE2qPnKqCX+zUOnlP2JhvCrrnf6jt0KncDLUHT5ssLqYe7dvIHkYfM7frxVenW
	 FALMfpzPycFB+jD/a4EKylXpTr4693+32b7rAW6MyF9fX6S1w6qAgrgkNXClc8wF2jKql
	 ghzWZyeMU7f9NUvKrS3PP9b4gzqyClrG+nas5d6ouEqB4dgl7lbqvRWCcMqQPSFHNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khH9rwEc;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B7A606A324
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B7A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khH9rwEc
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566cf8359cso2642966b.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347409; x=1797952209; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8W/JEEHRtvmGAzSPs9SQYlpuMAXQflgDYhGZht0PR3Y=;
        b=khH9rwEcsSMRDch0a//xw8/CvvcSunl/2/uz+tWjr/BFXhgPu5fKgZQAmwnnsbTE84
         B7UICACdVUijcJdXsPcrn5G1muR8w+dIrbUrkSN+51HXp86UknEHFvcFyNppHHmZBwCI
         GzU00Hd1hI9/XspvDj0IRpQxZ532B1L1Ivi4i2sBbZ03y58tL8PIXoC+Cay4oxhOU515
         9ceETZ0Yutqkd+CoMWSQDcYCm826dMp4B+nNpIH092ezBQTUBdgw5zUI7GCU1Mwu7u0e
         +2bzSrZVkmpiQzfLBSxzXGd0iLtELsz4a1uG/NDcdo3GRoVZAKVfNNQh1ZmYbNwxPV3S
         91cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347409; x=1797952209;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8W/JEEHRtvmGAzSPs9SQYlpuMAXQflgDYhGZht0PR3Y=;
        b=YhHWNk3eFKmh0ZxZBwm8WcRwNlGg1M7q3BTFQOLEXp43t3SLoPnv8iDjEkJFhGuecL
         DQlXnftwBPR+Z4t7LMwYGNaMPFfmAkwN91Jb3VjLx3CYn1GaRGg1WbZd9mvDaCbean3m
         QOo8mMLOnYkb0VfSoVQYbybWcqYBopqZGnzZ5CzTcnRSdan6vX+gJ/jhjMI8e2ZEWMdm
         aItmYseF/rsGNSdTcuKbfmYkzDfOVPhp1S7b4LN15kNUtXbTBFdwVUBxgiuvcOtKwwAC
         jrjoJNeWJUEsPKP96zOZKhL4cFT6GlWYf912mDy8nzH7f4Oe6pn8lAU78Wf4orIApEvw
         2XCg==
X-Forwarded-Encrypted: i=1; AL+hErHPfpxibRcbbnBPEIWZ4eFl4VollQYa1+CioOOcmFYQpyKaQ5xMmAdZgy837k9Pe+LVwv5czSOU58Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjc4CR746GgoCC6Nut0f9dcJJsV5l06NvWPeaGW7b2FeHgeFdC
	xZ1z0b23gF91pMjdhsEY1pC0GTdHpcDqaB9Z7tQLoYRekgBM5QuHX9Hh
X-Gm-Gg: AZFdTZevGvBUbXcAItw5lbSzrrpnmpIBva8TLqBcWtlq7n5Sln5SZVXAd+8kF5S97h2
	7QV5vvMv8Ga55aJ8+WyWJCNeosoQh58btwWxc0cBOKxpHPEg5lcr9nNJuCpgNwIR6BTTUSptaPA
	FIpwoqqJk+ULyMjQYCsXH0YybmVDkpBLW6CDYO14k9w8a+EOd2BUbR5O8vc+gTuWaRo7IkQ2Nhg
	3pp5r4lSQe6+cTz7RoHYabIDMHj+qHEVvXBFtNu56W+YKf2QA4hSeZSGErVnNayO2paO5daSKvX
	6HPalkywv0++3mKTcPweGJjes7i2nFXlr6DwJqHvTQ7IFSlJRMGQk2Syiub712g1XdQ6qD7Og8d
	1vG7UQ6Dvm2lp5+kgJ9PLulhtItFz5v9G73+WkIJRCnpJ6hwGBmwaT4EMqyYE4VUo+ar8y4QASV
	i/Hn5mUuBoYUXfyfd+uJ7UdLXhMxN84SM1xepAAHKWoykBZ5n7PKQwzLeFeO0d+TV/SvsCKeJgP
	gBfz0B8AyaBvrZTWQPAtDfIFYUUuPQ0NKpPm2jV5gpdFgUZi2ffk3EvsY/Fbvj6SE7efKaITAng
	tqSnlxfsYygTjzeuj3XJRyKQ8Yl2eSIbpMSaHv9uRtM5gAOU/y4/aBnf9vliJDTyas25
X-Received: by 2002:a17:906:c115:b0:c56:2fb7:7d50 with SMTP id a640c23a62f3a-c564b2f39f4mr193640466b.45.1797347408857;
        Tue, 15 Dec 2026 07:10:08 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578936acsm70883266b.62.2026.12.15.07.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:10:08 -0800 (PST)
Message-ID: <89ef9ac354a76e756273a14c5557a510ce8b0c8f.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:48 +0500
Subject: [PATCH v3 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY for
 each PD session
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
    Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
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
across the reset. Return the RX buffer before enabling the frame filter.

TCPM is registered before the PHY starts and unregistered after it
stops. Serialize RX changes with both transitions. Cache early requests
and apply them at startup without touching an unpowered PHY.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 85 +++++++++++++++++--
 1 file changed, 76 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 07eedf280..f7c7952eb 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -7,6 +7,7 @@
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
@@ -101,6 +102,9 @@ struct pmic_typec_pdphy {
 	struct work_struct		receive_work;
 	struct regulator		*vdd_pdphy;
 	spinlock_t			lock;		/* Register atomicity */
+	struct mutex			rx_lock;	/* Serialize RX with start and stop */
+	bool				started;
+	bool				rx_on;
 };
 
 static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_pdphy)
@@ -124,7 +128,7 @@ static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_p
 	dev_err(dev, "pd_reset_on error\n");
 }
 
-static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
 {
 	struct device *dev = pmic_typec_pdphy->dev;
 	int ret;
@@ -134,6 +138,8 @@ static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_
 			   FRAME_FILTER_EN_SOP | FRAME_FILTER_EN_HARD_RESET);
 	if (ret)
 		dev_err(dev, "pd_reset_off error\n");
+
+	return ret;
 }
 
 static void qcom_pmic_typec_pdphy_sig_reset_work(struct work_struct *work)
@@ -404,10 +410,11 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx);
+
+static int qcom_pmic_typec_pdphy_write_rx_ack(struct pmic_typec_pdphy *pmic_typec_pdphy,
+					      bool on)
 {
-	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
-	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
 	unsigned long flags;
 	int ret;
 
@@ -418,6 +425,55 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 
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
+	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, true);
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
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
+
+	/* TCPM can request RX before start or after stop. */
+	if (!pmic_typec_pdphy->started) {
+		pmic_typec_pdphy->rx_on = on;
+		return 0;
+	}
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
@@ -450,7 +506,7 @@ static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
 	return ret;
 }
 
-static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
 {
 	struct device *dev = pmic_typec_pdphy->dev;
 	int ret;
@@ -473,7 +529,10 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
 	if (ret)
 		goto done;
 
-	qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
+	/* Give the PHY the buffer before it can accept a frame. */
+	ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, rx);
+	if (!ret)
+		ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
 done:
 	if (ret)
 		dev_err(dev, "pdphy_enable fail %d\n", ret);
@@ -493,7 +552,7 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
 	return ret;
 }
 
-static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
 {
 	int ret;
 
@@ -502,7 +561,7 @@ static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
 		goto done;
 
 	usleep_range(400, 500);
-	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
+	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy, rx);
 done:
 	return ret;
 }
@@ -514,22 +573,26 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 	int i;
 	int ret;
 
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
+
 	ret = regulator_enable(pmic_typec_pdphy->vdd_pdphy);
 	if (ret)
 		return ret;
 
 	pmic_typec_pdphy->tcpm_port = tcpm_port;
 
-	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, pmic_typec_pdphy->rx_on);
 	if (ret)
 		goto err_disable_vdd_pdhy;
 
+	pmic_typec_pdphy->started = true;
 	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
 		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
 
 	return 0;
 
 err_disable_vdd_pdhy:
+	qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
 	regulator_disable(pmic_typec_pdphy->vdd_pdphy);
 
 	return ret;
@@ -540,6 +603,9 @@ static void qcom_pmic_typec_pdphy_stop(struct pmic_typec *tcpm)
 	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
 	int i;
 
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
+
+	pmic_typec_pdphy->started = false;
 	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
 		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
 
@@ -581,6 +647,7 @@ int qcom_pmic_typec_pdphy_probe(struct platform_device *pdev,
 	pmic_typec_pdphy->regmap = regmap;
 	pmic_typec_pdphy->nr_irqs = res->nr_irqs;
 	pmic_typec_pdphy->irq_data = irq_data;
+	mutex_init(&pmic_typec_pdphy->rx_lock);
 	spin_lock_init(&pmic_typec_pdphy->lock);
 	INIT_WORK(&pmic_typec_pdphy->reset_work, qcom_pmic_typec_pdphy_sig_reset_work);
 
-- 
2.56.1
