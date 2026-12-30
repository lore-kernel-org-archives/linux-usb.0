Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627815;
	b=0/EkqhXOeFw9MJDcqALgq3B/FzwQM0n5Lg6AP84LhzEsmn6E17R/yI5qdC2U8Anz2JwA
	 gUSoyWF5T6jWYQ2qGnMSVhrk1zQy78eZ7hY+UxOYVKe4MPjdB6vpQuiEpAGGELmbC9+Vn
	 Pz55mcZG63+i0Yzj4wrULJV7wOi3km8boWpXCZn9Mm+gGEU87PEnOm2QrksyMLbszBrhc
	 AyDV9oW/At1JsulZgS3xmVYLLdOCSWge0lT6MG8k4HYEm+R/c5ay+//y5P5hHxQH7NP1G
	 4Sx7Iebu6Kz0Yg3VmWmOLpIuP1uRF5RQOj47gY9l52eB095ShU2XXQXR3uJuXYi19Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tgIFMZoFLzTeuCRoWmL1CSbtNDQMuqfw+2MNGS/Lvv8=;
	b=5my5R0QcJmdBcOU4Jq/wYEkumbSAAmVfKYK26l+UMFqMfnZva8Fdy2PKu7GAclgVLTdi
	 5l8y9i0feQtFy/VNKjOf6dWEQ5RfL5ZbntPKJG45zd54lfPmZt/krquTLZxcmwuudY5Q3
	 3Y6cOvW7Pu6ps5fAJh3xYPTOlUWSqHxhAVcd2XnbapVSjlKsT4YLp6Sh2Ia1BTrartGT4
	 HmgasFMtAMyvX7optK2bnjZbuSg3D29iHNBf4HssU/ncj8E0FBr12qFNgE7xFEYrwtQE6
	 yIu59CywWAFYKAu7IxT/U2GWPq3zCMHZJu+QS9j/CvdzDuo825EjGAtpmFmUXBpDreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TICaSzZh;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE471606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE471606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TICaSzZh
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1004588866b.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627813; x=1799232613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgIFMZoFLzTeuCRoWmL1CSbtNDQMuqfw+2MNGS/Lvv8=;
        b=TICaSzZh86xAQqwPLAlVHJ/tJ8a293LnYrGR74BwM//mhrzepWNpMxVkXDukLfvP1w
         p8wQsOkCVS2EB/32exiAEsNlpIjT/vHzTYRltBvoowZGoifKSnDv8MQtLRhgi4g40RwT
         NmDS7FhVREGe0jJwj/ErdpzXq1DUJbfDbcv7xYZnrm6SMYm+JkU6Z5JEVoOjJ5zjrGjE
         CHOM3rk1RBgWODSfCDHLoAd00lRwUl+IOieBDDvyMkcXVe5ljrfhJrvJ86JUwehch9TZ
         0A7FieZkbcSgp5QIyrw9g6k+Ar6LPrl9d4PqxnCWLpx9hoFAG+N9qZvlJ8ePRie8AMmx
         qbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627813; x=1799232613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgIFMZoFLzTeuCRoWmL1CSbtNDQMuqfw+2MNGS/Lvv8=;
        b=IZUr6Ui3jpY8c6rZxFWeeocy098nQ/fsbhwSNUXlh4odSKZW0NUqchG14wsiUWRR7d
         Yp0f9VXkc87hC/YJ5Qmpu9EMzXYuS5sgN0mK76U6OS9xUAIOsHXKX3hHqa0lrzcCB368
         RMBlas6oo8Tzp09d0EB1M5UJDSnwidm1/scGIwbzoiu8Q6fi2RfVP/34wGx4uarGFk+n
         RDdx/6KeUhs0Mk4YQiFluJ0m8AP2KYg1ClNxsM/afS0T4ZvCt/QVx6WTgvykOGTiuYAW
         8xEpgkHmndb22DUCqMkQXNM8R9iHZv6/a57+Rg2qRTlKIU7laG/wUAqec5mlWR744Nl9
         gCAw==
X-Forwarded-Encrypted: i=1; AL+hErHc1zFmNiXKto+VX7jwi9+bMSGuFNsI+pHAeSMbFNrPGbU4dUfqiuEpX0aByB2SEHR1fSCr7sdh7Cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbon7rtwd9Obmc0hJKjUaXOST0+RuShdom4HZRoh0rGZQRByAd
	3F0Fh3CFFoRmdkuTqXihc2frHyMH233uAGqmpQZSw5fvOTSImOoc4Cqx
X-Gm-Gg: AZFdTZe/Lr+XTte24tQmUHhN+Ee2wCmAnjJcPi2GGrOXthzwyZka5TGVkg0zyNtlA6/
	1xAcH0aK2noHwJ27ttv4sKQ9z4/hvJdFhG8JRlsr5pA5aDY/BO9pCziHsfcMooYvaqyG/A7hCI8
	Trimx8mPs1gATgYSFg1WlHNqvdRJfKamwUdeiL46vljGDyMr6xer/NJ7bLj72EYk5KWMP/Ti8Qz
	LEPmFnTNtVhB2CGMLyTlGaHqiO6sFxaQmBsJvQs2dcvg3MCtvADwC9OgBNQOvWL3qBv9KMuMqfI
	DJsudSEcjcHeWDyty3LAfl67ljVngzepHmsrKYfSqBcd+KR6KEVtD8u2wGgmUx8lpIuj+TFW8Qc
	XFQVSF5S04ha/A1eZi++FRNHjNWFIfH3bxtRBXr7lhq3AGxS7uSj+JmTilx8Qq0xPgQSm7KrJUS
	svm17swbPOCw+uJ0eSPdI3udL7e5HOaOVeyZ2as3DnqV+FmlGd9qKB3nMIDcxhANq9gh5MrUL8u
	n84wQ2gibWZKBQbpVTpLqYLjfuhSbtqXf6BN7YNcBa5dbg34jKMQC52m08gSCUWmv55awLSBgqe
	V0411XSE/v7HgTKF6mWUkmnzntV0bD6Ui7IDfCRxaMBEUoTVqqYsu9rcbNNCI7irEyj7StAArcw
	yVyrqYg==
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr1474949766b.9.1798627813101;
        Wed, 30 Dec 2026 02:50:13 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2905sm974888566b.36.2026.12.30.02.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:12 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 2/6] usb: typec: qcom-pmic-typec: drop the software CC debounce
Date: Wed, 30 Dec 2026 15:49:56 +0500
Message-ID: <20261230120000.62001-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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

The driver ignores CC interrupts for 2 ms after it changes the CC
setting, then treats CC as valid. The PM8150B also debounces CC when a
partner changes it. On a Xiaomi Pad 6, TYPEC_DEBOUNCE_DONE was clear
8.8 seconds after the last software debounce had ended.

get_cc() now checks TYPEC_DEBOUNCE_DONE. Remove debouncing_cc, the
delayed work and the interrupt filter.

Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 59 +++----------------
 1 file changed, 9 insertions(+), 50 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index ea2376e..b5d9ef4 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -17,7 +17,6 @@
 #include <linux/string_choices.h>
 #include <linux/usb/tcpm.h>
 #include <linux/usb/typec_mux.h>
-#include <linux/workqueue.h>
 
 #include "qcom_pmic_typec.h"
 #include "qcom_pmic_typec_port.h"
@@ -178,8 +177,6 @@ struct pmic_typec_port {
 	struct mutex			vbus_lock;		/* VBUS state serialization */
 
 	int				cc;
-	bool				debouncing_cc;
-	struct delayed_work		cc_debounce_dwork;
 
 	spinlock_t			lock;	/* Register atomicity */
 };
@@ -220,19 +217,6 @@ static const char *rp_sel_to_name(int rp_sel)
 #define misc_to_cc(msic) !!(misc & CC_ORIENTATION) ? "cc1" : "cc2"
 #define misc_to_vconn(msic) !!(misc & CC_ORIENTATION) ? "cc2" : "cc1"
 
-static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
-{
-	struct pmic_typec_port *pmic_typec_port =
-		container_of(work, struct pmic_typec_port, cc_debounce_dwork.work);
-	unsigned long flags;
-
-	spin_lock_irqsave(&pmic_typec_port->lock, flags);
-	pmic_typec_port->debouncing_cc = false;
-	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
-
-	dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
-}
-
 static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 {
 	struct pmic_typec_port_irq_data *irq_data = dev_id;
@@ -257,8 +241,7 @@ static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 		break;
 	case PMIC_TYPEC_CC_STATE_IRQ:
 	case PMIC_TYPEC_ATTACH_DETACH_IRQ:
-		if (!pmic_typec_port->debouncing_cc)
-			cc_change = true;
+		cc_change = true;
 		break;
 	}
 
@@ -377,11 +360,6 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 
 	attached = !!(misc & CC_ATTACHED);
 
-	if (pmic_typec_port->debouncing_cc) {
-		ret = -EBUSY;
-		goto done;
-	}
-
 	*cc1 = TYPEC_CC_OPEN;
 	*cc2 = TYPEC_CC_OPEN;
 
@@ -462,13 +440,6 @@ done:
 	return ret;
 }
 
-static void qcom_pmic_set_cc_debounce(struct pmic_typec_port *pmic_typec_port)
-{
-	pmic_typec_port->debouncing_cc = true;
-	schedule_delayed_work(&pmic_typec_port->cc_debounce_dwork,
-			      msecs_to_jiffies(2));
-}
-
 static int qcom_pmic_typec_port_set_cc(struct tcpc_dev *tcpc,
 				       enum typec_cc_status cc)
 {
@@ -522,17 +493,15 @@ static int qcom_pmic_typec_port_set_cc(struct tcpc_dev *tcpc,
 	}
 
 	pmic_typec_port->cc = cc;
-	qcom_pmic_set_cc_debounce(pmic_typec_port);
 	ret = 0;
 
 done:
 	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
 
-	dev_dbg(dev, "set_cc: currsrc=%x %s mode %s debounce %d attached %d cc=%s\n",
+	dev_dbg(dev, "set_cc: currsrc=%x %s mode %s attached %d cc=%s\n",
 		currsrc, rp_sel_to_name(currsrc),
 		mode == EN_SRC_ONLY ? "EN_SRC_ONLY" : "EN_SNK_ONLY",
-		pmic_typec_port->debouncing_cc, !!(misc & CC_ATTACHED),
-		misc_to_cc(misc));
+		!!(misc & CC_ATTACHED), misc_to_cc(misc));
 
 	return ret;
 }
@@ -617,8 +586,6 @@ static int qcom_pmic_typec_port_start_toggling(struct tcpc_dev *tcpc,
 	dev_dbg(dev, "start_toggling: misc 0x%08x attached %d port_type %d current cc %d new %d\n",
 		misc, !!(misc & CC_ATTACHED), port_type, pmic_typec_port->cc, cc);
 
-	qcom_pmic_set_cc_debounce(pmic_typec_port);
-
 	/* force it to toggle at least once */
 	ret = regmap_write(pmic_typec_port->regmap,
 			   pmic_typec_port->base + TYPEC_MODE_CFG_REG,
@@ -662,26 +629,26 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 			   pmic_typec_port->base + TYPEC_INTERRUPT_EN_CFG_1_REG,
 			   TYPEC_INTR_EN_CFG_1_MASK);
 	if (ret)
-		goto done;
+		return ret;
 
 	ret = regmap_write(pmic_typec_port->regmap,
 			   pmic_typec_port->base + TYPEC_INTERRUPT_EN_CFG_2_REG,
 			   TYPEC_INTR_EN_CFG_2_MASK);
 	if (ret)
-		goto done;
+		return ret;
 
 	/* start in TRY_SNK mode */
 	ret = regmap_write(pmic_typec_port->regmap,
 			   pmic_typec_port->base + TYPEC_MODE_CFG_REG, EN_TRY_SNK);
 	if (ret)
-		goto done;
+		return ret;
 
 	/* Configure VCONN for software control */
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_VCONN_CONTROL_REG,
 				 VCONN_EN_SRC | VCONN_EN_VALUE, VCONN_EN_SRC);
 	if (ret)
-		goto done;
+		return ret;
 
 	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
 	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
@@ -689,18 +656,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
 	if (ret)
-		goto done;
+		return ret;
 
 	pmic_typec_port->tcpm_port = tcpm_port;
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		enable_irq(pmic_typec_port->irq_data[i].irq);
 
-done:
-	if (ret)
-		disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
-
-	return ret;
+	return 0;
 }
 
 static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
@@ -710,8 +673,6 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		disable_irq(pmic_typec_port->irq_data[i].irq);
-
-	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
@@ -758,8 +719,6 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 	pmic_typec_port->nr_irqs = res->nr_irqs;
 	pmic_typec_port->irq_data = irq_data;
 	spin_lock_init(&pmic_typec_port->lock);
-	INIT_DELAYED_WORK(&pmic_typec_port->cc_debounce_dwork,
-			  qcom_pmic_typec_port_cc_debounce);
 
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
-- 
2.50.1
