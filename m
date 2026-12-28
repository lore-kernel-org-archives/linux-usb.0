Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447415;
	b=hrrQp05hba7ge15EgYec1YF6SXABxBwSpgD6rorWMSiwIpQ9JYwFmAmSr9zqDhbMzwJm
	 Xi75npVTUrBr7VxORoaY992pYhJ75o2ro+0d7ewkOo+9ewIrpFeIYF/53Keapchmwtuyv
	 T0lydfeBq9HQFOWYbsRABT+BcWPDSS/PbPLg/aZx/Tg2E3nxFs0z5+st/QUYNRFCZ+ynd
	 QYHJGgeBnhpwUN/qjJyCBglP2N93/0xwyrOIq2v0UGqHP1ZJDSno2CcA5uXe6tQh+bzKt
	 3/au5wOuyJqcIY6oolOGoRqekDppSG6giIX32rhs3Qz9Ev7sF59iCIDfnKAvJ94mZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G+wc1p8YwoNVsog2W6aXS1svq8R6TwA2UayT+veHeo8=;
	b=GJgJLQUxHgkRc4xpIfRLcUzdTIJEtxqxpB64zG+F9yzNSOEMeaU9/71WX+xvOlh3k5nu
	 X1welwnDtRznrMVDnsD67/pAlc9ztllugIhzqx2hGoGEbmaVgHtPA3yjos2IcOoHkhB6c
	 h/XPehk+N3K8MKStH0ZSFZNJcI4gvEJpL8ew+5jZTb7hD47uPJbQ+QQqyWYMIBZ/DlAOs
	 EPPzODN2VROzsfJ5di4BsCq6wp2J2PxX4HdXMeBZTeJO1I/C+Gud4ZzUx0/ZLTMPtrJCm
	 JA+6qQoHg2S+doqOdM/rrlX3tb3u+2Mc1ivxiBxiqkQugpPzUo5YLsR1ayQdJ63dKRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nTTe/tOj";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F09606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTTe/tOj
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso798511366b.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447414; x=1799052214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+wc1p8YwoNVsog2W6aXS1svq8R6TwA2UayT+veHeo8=;
        b=nTTe/tOjQNVP5KV2hG6L9nCgpY4+S/hwd9+J+qmWNZFZqnHWPHd5Ez4qObGYXFFhLY
         vGFFQV3gzJCk0nHYx4iv6xK/k2PFSOkQZgg/7ffb/jLdsJx9MRBt1jUM/hyqWBxXYe6x
         3bOpvTe8f9GjsoZca1z8evz55L3zs+fY3Pgf5x3/bmxHDEm2w10BFOMf7V82BFSeyRht
         ueiAGi1ouK9hyI/iw2+o+7gy1t3hRJ7b3fvQWFzlYKHWXu6uyz5Fe1o0u6vVmFp4VscC
         QsDoRSIphpckvlxjoEi/OisfXolNEe4DyiouhkSmFTA5bkfFhDRmvT83LqhGrHXYT2Y5
         yayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447414; x=1799052214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+wc1p8YwoNVsog2W6aXS1svq8R6TwA2UayT+veHeo8=;
        b=jH8mLNQJryiKghJCyIOIktWiVSJqkVECnmCZdtthB5emtDEgyZtgE97bAtDQs7MMCv
         Cf02iaxFTeqa9opmDMGGpZ8UY7eUFBeC2I21gQwUeiT6NwyFQPZcWOp8e5znKV33KNw9
         6kn5AFf67ACD704Czuft5EmNFXoQY0EURxDXuAI/BfT/opgRW/bewhYQ7PcMFTsVSsne
         VjhbsaSsUz5ufqXQAOXanWNIHvx8NJgWqsnBW6nYORgq3/ocwYMdBGkJXzQJ12IEtFXK
         9AWJDdxNp1YwsXEr+m/FwFSQUloHpBpDIHMwwnFC9bmOrgP1eIqmm41JPDYtAxy6d1LI
         PH2A==
X-Forwarded-Encrypted: i=1; AL+hErFoYRs9qwcajlJkKKHXHd6uUsT5C76n8YWtHiSg/ty/gbUbQSMJLAGoZ/xKBMWTGTF9arvDMJ5xYS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFntqZ0/NCY6n0BlUs4GiNEqs4uwuxi4ABqy5wwSUpuZF+hePXq
	wJwV/0dvhMuKdQJxisJSuUElJfQikze5ogpxAtDGWBq7kYtHRekQP67r
X-Gm-Gg: AZFdTZeW79PsTN6UrYHYiUX3ITnsEurkM4Zo57Kbg9peSZD0NCLfziYsKzUAXAD+wpN
	BZ+WF1W8X8TWWFrQAfRV9M6xp7QfowxG1QEq86s7JmbIyw22vF8MQn0N0uXAaRzhqqSFdFFGCGU
	FZlf0Fy14UzJGEbSsLPqX21YmJEAn5j+zMhZ12H9uAklGVJqoekPtYVrvmZc7/XFWFEcXV8D4Ym
	D24AD+gO5P6NAvzGoKu/qh+vDSc4AyuoVLHSLya7C7IUEGdQWM25iYsNyHVl6vWOpw4DPp5iWuk
	pYnRGbCyLyN1veIQNKW0MmDLaXnG6eH9gUidkcj4sUD09w0UTAHYw17o+KVVlgbroOSUSULCdfM
	GwYbo21iTmToSmLPLrCZ7vBprsI7U3H4AxqkgHUcGFitC6NUpKA995kQTifbalSYB0MucIorNX4
	Ghst2GaqJUQ0Qa0AnkStxF05JVRhWZ2M0hIokVHBmYIts1rnxoBbN2STJNPN6jfsb9OnVClL818
	9SZDsOUX4YuR/tX7mWn1NIjNSfuYEu1AYAL1UmhaSqwyqsRTlFoAXcBFxgvaVJKx+U8V/3YEE/b
	WG/W/jIRvKN4HcO27m1hHCnW4tFe1M7/M2nb0iRBWQt68XPxFecyyguudxR9jYkRICLBWgxvi/0
	Aka0c2g==
X-Received: by 2002:a17:907:a30c:b0:c55:8a36:5c38 with SMTP id a640c23a62f3a-c59ea7be93emr1057910566b.11.1798447413761;
        Mon, 28 Dec 2026 00:43:33 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cbeesm763461566b.67.2026.12.28.00.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:33 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v3 2/2] usb: typec: qcom-pmic-typec: drop the software CC debounce
Date: Mon, 28 Dec 2026 13:43:18 +0500
Message-ID: <20261228084245.30213-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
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
