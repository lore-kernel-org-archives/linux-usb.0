Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447448;
	b=kvkyVmkOQ+NjdY8JG8Gv1BnRw0bDTXtRkyGQcZPpv6K4kF++3eRqS2UXmeywN0Ue0uAZ
	 g5rynwRPib1SgS1DO/Ftx9/TZqSBeiz2vallViq7SrN1B5tZs/G2Y/srR0vQ6yz0Ep9er
	 9Rkit8tDBDGMKDe32zspfRNpjEbe3e5NtXBUAHInzlkvtHnpyDteu6f7DHGWrtSwvbIwu
	 rWG4Y/njcEkzYvSZKmYeIDeoLUJyIrvlZa6bQlBPdx9LuD+CwGNTBq5Fzce9nzOvZILq3
	 NZoaRSxlfLJKlrKN4QrJ2Qw4Q0kCU3dj6a8/CiQiuGrkwRwNzIZM9q//qUflhp0O9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4hAhy/jcmra/IWoB6ahURr6KeT6ATkJhg+C0FHAUoRo=;
	b=cp/lSagT3DBlyVGpizbvPVN2QsquHYwKam10Wae8B7eeNhpirrGn20X3y3rEkFNUAGrE
	 mABmNsF6UXjcOZcDRKPpeFaxibg4tXhMtCswZ2LCIn0lYBAi7PryMiZkz1Eiem8upE+IB
	 19Z4YwWTibhiwnp+5UCMYxAITVo0ugRksdu/LwPR88Td56+ZLacYRqgp8lY4DkES9r/Xd
	 49mBIIAQZHZX3VZKqQTqtMIkwJMUkR/glZ/YmUiMhONPzc9cr0kbRZv4qrnydvKIPZTAA
	 8OjAyOGO9qu4LhBfZ/1FYMOcqONnzuoaiElo3l0FK5CVgAyOsI+VW3vO6HtA6Y520rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TriCtEpW;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AAB606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AAB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TriCtEpW
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so6111742a12.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447446; x=1799052246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hAhy/jcmra/IWoB6ahURr6KeT6ATkJhg+C0FHAUoRo=;
        b=TriCtEpWItoNVBEjYjWzrmDRkEwUc7biOZ8oNHUrAgQGtxgUzuISsNvfQK0SSBu7bX
         GoSTaAGGpIqs8qzqE/vWZ6wnqRcln845GgmQD2wmeLMI7pw1x9sia4AqQ72hZGPgYsFS
         pLSMvm609j6FXhnBLtVHCYtEuCywBUo6ZqyZxSXwi/Ou1guo7nkQm/JRHaJdYbKUdXrc
         L+yVNa7BfqiL4s+5So6wjOCOKzfLwl/gTQ20R2oyV8J02zGXWvZAWcplyErOxmx0x3oO
         u/6+Qu4CPGspxmnYjwNlbP0XpX2488dxsXeoJUWK+X3uebwdLoabEfTWJrsTh5GyGv6c
         CE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447446; x=1799052246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hAhy/jcmra/IWoB6ahURr6KeT6ATkJhg+C0FHAUoRo=;
        b=PVGWlJmMhGP96skoJIw9GF22Fo7HVW6HQabpVZy1dQBTBEAhlxOVU5rUAOAPe/KJTZ
         eWYfnsQdjUzh/uDv7pfz71CscNDPGYFx52/9j+R1T7d4UzTBkIoJNpAw+ZtxdbyZpCpN
         LrTg5A0nhPUwSpfG42cwETm4S6YB504msCYGQO8eKx6FO/Wb5W7xXpdvas/wX1h4k64b
         7/6tqMgvF/Qp954eO5RN7AjQQEF1NBFMpLDtDnIC4jeQ9PzlgchSMm/aZEW3C1Siy5Uq
         EqwKp9KbIekOQiAtv4etu/veWVlcxEFsDSwEG+DnQROe3yXUYl72kimRP71zybULF7qA
         KcVQ==
X-Forwarded-Encrypted: i=1; AL+hErFlDx0KDEpuhW+zBx8RrTFGmcnxkfXsxY8igS1xHUacgYMfkWGEEV3Nq8k/KI3gJN2fZzj61SOSPJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE6pLH2SjZ0wOmI0jCjNJ54eV4LL7O2y9bdbLKfw3sLRhWpRhm
	Ec/2a/pVLCEKakvetnRz2Fx6fkInfCvxVvr52qVziUtWH0a/qrcqWBCi
X-Gm-Gg: AZFdTZeOCGUOvVFfEo0WEtOD+ezsLuWvltB5/4mjUmi27to1OlaGtHrGXM8mhJjJTiA
	WPExe4wlbYSolpYemWMib23OC8W9QnS8bhsjb0pyQxVrb2oDgHBNXB0U/dnz0EOLDMzMfzuhkNg
	JRa66850EHW21sSF9Wg4OqTnx2fXW4V1hCKoUK2RQUEfQuEXf1iW8UhYciqwohIdzYhoVD7dcRc
	uAYJjjf2KrAkATIgvoPtYzXP3rzWpME7zemM5CL5oDBJrqvLHEAwgem9RBnR0sF830UG3nnzEN3
	ri7eh+FpIulsC+GcnfWvL5EtdJd36S8wQ84OzFNKSAAXCK3ckaKqL8qHu9j01Q1AvXBZLeyerSg
	QN82ODl6p/s9OmmpHxJ3FX2JTfJ7CXU/Xk1hJriKJmhSsrVDJi6Fw9np+IQ10nXTfOdNz08mvS6
	rVJmMOa11dedR5oOLzUE2uRrTKTerAhf/3jvgUBBKyDFENFeS1Otyar/UYqdiLoDTpS4Wj8yF1Z
	kM4WHsamZJ3kEfVohEXVkYg8JLo9NshaChsw1if7g3/u/BafWqthJdNM8oBG7IoQf5AJ92/N9HQ
	b4Szji0ZZ2Z7HCx/pFnc1HX/NsbxbE8sECtOFWvblowqLXI5j2UacRCeG0HIsSy/9EQsPtuk6pO
	INf+SOQ==
X-Received: by 2002:a05:6402:241d:b0:6d1:c40a:d1b6 with SMTP id 4fb4d7f45d1cf-6d2ffabd32fmr10585999a12.31.1798447446413;
        Mon, 28 Dec 2026 00:44:06 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3cc504376sm5041848a12.3.2026.12.28.00.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:44:05 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 5/5] usb: typec: qcom-pmic-typec: support wakeup on attach and detach
Date: Mon, 28 Dec 2026 13:43:36 +0500
Message-ID: <20261228084245.50421-6-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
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

Plugging a charger into a suspended Xiaomi Pad 6 can leave the port at
5 V after resume. TCPM can miss the cable change while the port
interrupts are masked.

Disable the port interrupts during suspend and sample CC and VBUS again
on resume, when TCPM can access the mux.

Let userspace enable wakeup on cable changes through power/wakeup, using
the attach-detach interrupt. A cable change that arrives before the PM
core arms this interrupt leaves it masked, and the tablet then sleeps
through later changes too. Enable the interrupt again in suspend_noirq()
so the change is replayed and aborts the suspend.

Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 55 +++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 38 +++++++++++++
 3 files changed, 95 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 4aa5869..8a51b81 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -111,6 +111,9 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 	if (ret)
 		goto port_stop;
 
+	/* Off by default, userspace enables it through power/wakeup */
+	device_set_wakeup_capable(dev, true);
+
 	return 0;
 
 port_stop:
@@ -131,10 +134,61 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 
 	tcpm->port_stop(tcpm);
 	tcpm->pdphy_stop(tcpm);
+	device_init_wakeup(&pdev->dev, false);
 	tcpm_unregister_port(tcpm->tcpm_port);
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	/* Keep TCPM away from the mux until its bus has resumed. */
+	tcpm->port_stop(tcpm);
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
+static int qcom_pmic_typec_suspend_noirq(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	/*
+	 * The PM core has armed the wake IRQ. Enabling it replays a cable
+	 * change that arrived after suspend() and aborts the suspend.
+	 */
+	if (device_may_wakeup(dev))
+		tcpm->port_set_wake(tcpm, true);
+
+	return 0;
+}
+
+static int qcom_pmic_typec_resume_noirq(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	/* Hold the event back until resume(). */
+	if (device_may_wakeup(dev))
+		tcpm->port_set_wake(tcpm, false);
+
+	return 0;
+}
+
+static const struct dev_pm_ops qcom_pmic_typec_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(qcom_pmic_typec_suspend, qcom_pmic_typec_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(qcom_pmic_typec_suspend_noirq,
+				  qcom_pmic_typec_resume_noirq)
+};
+
 static const struct pmic_typec_resources pm8150b_typec_res = {
 	.pdphy_res = &pm8150b_pdphy_res,
 	.port_res = &pm8150b_port_res,
@@ -156,6 +210,7 @@ static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 	},
 	.probe = qcom_pmic_typec_probe,
 	.remove = qcom_pmic_typec_remove,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820..4e1a289 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,8 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	void (*port_resume)(struct pmic_typec *tcpm);
+	void (*port_set_wake)(struct pmic_typec *tcpm, bool on);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index a70427f..b811ba2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_wakeirq.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
@@ -677,6 +678,35 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 		disable_irq(pmic_typec_port->irq_data[i].irq);
 }
 
+static void qcom_pmic_typec_port_set_wake(struct pmic_typec *tcpm, bool on)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++) {
+		if (pmic_typec_port->irq_data[i].virq != PMIC_TYPEC_ATTACH_DETACH_IRQ)
+			continue;
+
+		if (on)
+			enable_irq(pmic_typec_port->irq_data[i].irq);
+		else
+			disable_irq(pmic_typec_port->irq_data[i].irq);
+	}
+}
+
+static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		enable_irq(pmic_typec_port->irq_data[i].irq);
+
+	/* Changes during suspend may not have raised an interrupt. */
+	tcpm_cc_change(pmic_typec_port->tcpm_port);
+	tcpm_vbus_change(pmic_typec_port->tcpm_port);
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -741,6 +771,12 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 						irq_data);
 		if (ret)
 			return ret;
+
+		if (irq_data->virq == PMIC_TYPEC_ATTACH_DETACH_IRQ) {
+			ret = devm_pm_set_wake_irq(dev, irq);
+			if (ret)
+				return ret;
+		}
 	}
 
 	tcpm->pmic_typec_port = pmic_typec_port;
@@ -755,6 +791,8 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
+	tcpm->port_set_wake = qcom_pmic_typec_port_set_wake;
 
 	return 0;
 }
