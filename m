Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074461;
	b=pYL2gEvlkax7js8IBimi/IF4rMYc12SixTUgh4x3cFDR0ei5+WXk+RAh/4hM9sDm8nsG
	 DXP+fwmhEE6+M4Lr8I3dicR3k7DVCUrMBkzXpSM4mqq64jcosC7bqUNvmNFqrjI5KyduD
	 nNBdLTObfwPkIZ+v9uqiu1mNUy8tXiygq5Cq+MBMk+XVTOhjkPJPQTPTvsGR5VghLQHI5
	 5VohOF7zjPDhATGs1+wleoYfsKmZeRDoYTOrZnHf6TrSjExlIvp9+ohYu3s4x/crifnT2
	 T/zTyHRVqWzTmSCfdvLuQnbtYYZ/RC7txi5ZhBUwiyyWJv2Z+syMQTFyl7sK0pAATGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=aeNgM5juMX65dyQhtV/lTTbE2pIt/iyv8jW9QtJ5lGI=;
	b=os63AgchnyxbIqerM7e5uWXY4v9GjUkKnd8ZdBs2ERf/zvuYzxCEOwd43961mXDQxY+G
	 5AqC4iTb8+I7Dub9VvqQCvDLmSRykQfN6MUVn6Tz9UvyCbU5oN8TM1Ztd7iYb8eAUTon5
	 jjWUOAcqF5ZSSZb8Ur8kH1CgS2Em7uFXLCmjuRzwVVfGBnOwkxtmfnI3IdWAt+qeFCWbQ
	 EPUtRukGssyCu5BZOcf4ZT/J0Sqi+PUW9BMa+cGZMAM/dCzOQetbRz6fA8/kOOC3Es01c
	 lYv/eHruZL4y4xyWRmyVmTjZKliuxrEbQM40uNoZRjkOKaCh1NL3EHltsFdcRkWD6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpP1nzOf;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1182E606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1182E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpP1nzOf
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1394471a12.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074460; x=1797679260; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aeNgM5juMX65dyQhtV/lTTbE2pIt/iyv8jW9QtJ5lGI=;
        b=WpP1nzOfpq/+uaLt6TXldfOXpSDacATi+JNaVD55Khlec8QS7IMe8Q145ov2LbUPTW
         hpbdr27G358Z4plKlQHzJcCUgW80gEfMhzjDyGmUYugbr5daUh8WI/GThqAVbZUirj5T
         KuU2NleW18VDkGvN3BPvfQUaViUiDyYH/UL0Mx6o4zZLSUrp6OVUsz47gpc9UpLbu1mp
         Qctc66WwT1ez7oco0sa4p3LlQ8Z1JeXUf0WuRDozoUDfAM5T5DCkGyJbyF57h0BNl+7L
         zyRywkrHxxENSRIy4wDg0WDsOAvrXc1Lo3WkrfZONzEzzwEEVOMVTV4rmZrSDFDZ7i45
         NQHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074460; x=1797679260;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeNgM5juMX65dyQhtV/lTTbE2pIt/iyv8jW9QtJ5lGI=;
        b=WY0TMS5uEhAxLbaIvy9TEHI5DH5sl+dXMVK2wYPe1jJWSpnEmhlLiM+wkQTGHqysYv
         6wn1s2NaerDwLOBNXwD1+viEOPU0hVn/LwfxhAUtMXaEowJYAffoH83BaWw26NP6zARO
         D1VEYy1g7A+iribZdd+zURgH3iKbgoyCWKMU0RPSzmSco8Drw42oQ5x5p7t0UtUCuveQ
         YQXMWdeHBPnQ7oKKT4XkFjjMr76oiYyuG/UtJQNSlbsw5LcXj7oZznxIVdfxEm2f8y/I
         SsQ87YLfCWpbzr9Aza4KRIX7jNsP0ugSwcABLogJdAjF1CoZ1vDetwFQS8K+jUO+bSVW
         Kf+w==
X-Forwarded-Encrypted: i=1; AL+hErHr0qButFXZnij9JgnlHugX9RfpDTrsEFswo6JLoE3S7+UOYWKmUHMboBprK6AqJy1qULeJn3qt4ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjJ3wb9Sx/ja1jg4pSPpmDl6n93rMuCaqWNi6CvhK+caup1Nhm
	2IclYLtmMmnfZAAO5l8N1rn47F4PeTF7zShPBnaHWalD9H0PYkkkZ3AP
X-Gm-Gg: AZFdTZeGoCJlzSPMNUCF4W0f8P53T/WTchLpqM3M9rUM15rsAptALqjrE2C5a1B4RhU
	rEmh3XeV3dDpmUBlXCtwebeNU6PhD6xG1sUQ2DIoZfbgGNx6ENZtUwpeq+IY8vLhyHG3vSkryW3
	hJB4CJqtOwhFX0D8SGf1PylrSWiJfQzRiyoyAWx2KPrr+CK55NMzZku3XLoqChYEgg5Xbg+bbkJ
	LQQzM7UNR/drGPVAoUo0keIpgtWofa9tXyFkkBSKtGhZYO63gMHa1AMOGfJG2S6QCAZKP8VpjxI
	5h39VTC9UCBp72MUAJ58Fo1f9eEV7v71J8lkmOFWSVY0wX4BRx0YuRDKniGsd9ltatveNfB1b8/
	Z1GExbvavzvG7srTNU794Dt29HA2KCyR2F7JnBpvr5qQMIoXl/ZVyoayWCaCdInwBbS4q3JrlAz
	cOl/bn+qtLE1ycGu+wvgoC1WfrjMv4BQUzT6Tz3fBrXgBYovzcHjbS4ErFgO2X2iKkdMmg4lBws
	EAcIqMixJQekHtGqlYGo9Owp5AIJPSeJfd/iRmNNYlZPYYnO4+bSuLRyo1zZ7oxoOj9yYRW2xuw
	q42lvCmqJez97WLYLQZPGC9c2y2n60Nf7ttigFqg9swcdm1zj/QDq8ImH2M=
X-Received: by 2002:a17:90b:5348:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b8e9fd50d2mr358907a91.31.1797074460309;
        Sat, 12 Dec 2026 03:21:00 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm5223733a91.1.2026.12.12.03.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:00 -0800 (PST)
Message-ID: <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:32 +0500
Subject: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach
 and detach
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

spmi-pmic-arb masks non-wakeup interrupts across suspend and clears
their latched status when it unmasks them, so a Type-C attach or detach
during suspend is lost: after resume TCPM still sees the old state. A
charger plugged in during s2idle stays at default USB power, as the
charger driver finds a BC1.2 DCP, and no PD contract is negotiated until
the cable is replugged.

Make the port wakeup capable and, when wakeup is enabled, arm the
attach-detach and cc-state-change interrupts, which are wakeup sources in
the downstream driver too. Wakeup stays disabled by default. On resume
let TCPM re-read CC and VBUS, so a change made while wakeup was disabled
is noticed as well; flush the CC debounce first, as get_cc() fails while
it runs and TCPM drops the event. Report attach and detach as wakeup
events held for long enough to debounce CC and negotiate a contract,
which also aborts a suspend that races with them.

Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
v2: flush the CC debounce before resyncing TCPM on resume; hold the
    wakeup event 5 s; suspend/resume moved into the port backend.

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 25 ++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 59 ++++++++++++++++++-
 3 files changed, 85 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..aae8430 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -110,6 +110,9 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 	if (ret)
 		goto pdphy_stop;
 
+	/* Off by default, userspace enables it through power/wakeup */
+	device_set_wakeup_capable(dev, true);
+
 	return 0;
 
 pdphy_stop:
@@ -134,6 +137,27 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	tcpm->port_suspend(tcpm);
+
+	return 0;
+}
+
+static int qcom_pmic_typec_resume(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	tcpm->port_resume(tcpm);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(qcom_pmic_typec_pm_ops,
+				qcom_pmic_typec_suspend, qcom_pmic_typec_resume);
+
 static const struct pmic_typec_resources pm8150b_typec_res = {
 	.pdphy_res = &pm8150b_pdphy_res,
 	.port_res = &pm8150b_port_res,
@@ -155,6 +179,7 @@ static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 	},
 	.probe = qcom_pmic_typec_probe,
 	.remove = qcom_pmic_typec_remove,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820..f39278b 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,8 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	void (*port_suspend)(struct pmic_typec *tcpm);
+	void (*port_resume)(struct pmic_typec *tcpm);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index 97eb452..2f065e4 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -233,6 +233,9 @@ static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
 	dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
 }
 
+/* CC debounce, Source_Capabilities wait and up to two Hard Resets */
+#define PMIC_TYPEC_WAKEUP_HOLD_MS	5000
+
 static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 {
 	struct pmic_typec_port_irq_data *irq_data = dev_id;
@@ -268,8 +271,15 @@ done:
 	if (vbus_change)
 		tcpm_vbus_change(pmic_typec_port->tcpm_port);
 
-	if (cc_change)
+	if (cc_change) {
+		/*
+		 * Report it, so an attach while suspending aborts the suspend,
+		 * and keep the system up while TCPM debounces CC and negotiates
+		 * a contract.
+		 */
+		pm_wakeup_event(pmic_typec_port->dev, PMIC_TYPEC_WAKEUP_HOLD_MS);
 		tcpm_cc_change(pmic_typec_port->tcpm_port);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -707,6 +717,51 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+static void qcom_pmic_typec_port_set_wake(struct pmic_typec_port *pmic_typec_port, bool on)
+{
+	struct pmic_typec_port_irq_data *irq_data;
+	int i;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++) {
+		irq_data = &pmic_typec_port->irq_data[i];
+
+		if (irq_data->virq != PMIC_TYPEC_ATTACH_DETACH_IRQ &&
+		    irq_data->virq != PMIC_TYPEC_CC_STATE_IRQ)
+			continue;
+
+		if (on)
+			enable_irq_wake(irq_data->irq);
+		else
+			disable_irq_wake(irq_data->irq);
+	}
+}
+
+static void qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	if (device_may_wakeup(pmic_typec_port->dev))
+		qcom_pmic_typec_port_set_wake(pmic_typec_port, true);
+}
+
+static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	if (device_may_wakeup(pmic_typec_port->dev))
+		qcom_pmic_typec_port_set_wake(pmic_typec_port, false);
+
+	/*
+	 * The PMIC interrupt controller masks non-wakeup interrupts across
+	 * suspend and drops what latched meanwhile: let TCPM re-read CC and
+	 * VBUS. get_cc() fails while CC is debouncing and TCPM then drops
+	 * the event, so let the debounce finish first.
+	 */
+	flush_delayed_work(&pmic_typec_port->cc_debounce_dwork);
+	tcpm_cc_change(pmic_typec_port->tcpm_port);
+	tcpm_vbus_change(pmic_typec_port->tcpm_port);
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -787,6 +842,8 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
 
 	return 0;
 }
-- 
2.56.1
