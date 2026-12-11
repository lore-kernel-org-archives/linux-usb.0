Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005876;
	b=rtizkYyjyz+lDll/5m6YOM4QdqmClVjxKM803Jbo2Gm8PkSz4Qaze53uHxdK1oaTRalc
	 IKiU9oVggpPqfE6AT8pwMO2eVMlOh0sHcz0I3kFNjbi93+mf/V7+LwGNnWZdPg+027cRA
	 wu5qS+XBlX6vOASUSZUhoEA1VAjzho6x60Z6eW1+wA9OawAXRSnMwq+4bi8VvVs/JjmyK
	 o9s+VIiwN3Rom5hZBOO3Ompf3HM5+RzpeQJAwItrqwnUGKPfefLwTq5KBOa8nFxOw6KCb
	 +AI83LxUQ5sjm68Nv0fYDLPzS1X5qf1beqLS/VB9z9WXiJKW29XByoYsBZV5ohxMVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
	b=HH4h3Xb9uxDAVJYmTVDyOcuAbz0SQl+W00jA5meERxThYZoSoFDZyuWriXNSEz913BZy
	 vPsbUwFbvO/wbOeZlr8phqK1j5NqJ1+CBAyPVmrN7n/DETqV9t4sbGHcPQrxU/hf/5vAQ
	 1yxOtoc1cmgleHAbXkPDMEmBwdHNHmNySQNpzyFs9e/vxb1STYSJ1yRwcA6ZgaVnpkDJW
	 EorAuFh7Bx1/MPoEozc9GnNh44I0ooRCBfQNDO/XgfjjDxzvbMCCEfvOq9mogkBo7XSZA
	 BbBmDIWyQcr0CNrkUuXCVDurkuWnCAgLGkPkRerERm+hibVD2G1Faj+WEsHo1CB5XSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA00606A331
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA00606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso9259425e9.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005874; x=1797610674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=iLfHUJV0hJ3MAEy2y7hCChjek29BoXgmwuloshEn8TcydvvETZeXflid12nFXLyZU3
         uAc44/QLZ8WwbuK7+/+2IgFoe5z43mEkr48RXJNgr1JQcmv5m7q/Q6vQfsxOEBE74DNO
         7CHEvfe6P+I4riLosCi14uiIMYzo+bMVYPEWqXRT0k9tkyXlXjd+toVL+7qbhHHYHJbW
         H43DWEwAsVaU2uvjcW2ogDOl7u2kCXeK0Kei7h/hpkRw8EL2WkfZS9mxj2by4fPjVfnl
         OTp37DZ0iUDkdGUFUmu3eAjNVH39moDXEIX6Cgin5vQsGppZgnOIdFnDP0usKwuhK0Hy
         1fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005874; x=1797610674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=UkXU1elRe47nXk3UkhcVrfIYQGp+zFihtjXuqcGd3/VvrpB32cpK9GhHLcOvNBJyGs
         /4zej4sjAfrWXozoDRIxxOt/O/Kt0pfw1zkQvtE3Bc3Uwi0O63Yx5AhMnANcaMwuK+w8
         8EEvqfwT9oNu+xneCMzTiOZRGX32iaU0hJ8Tj8RrMuTO7NzBAsIPz2sokbCCiCOfvU60
         XVL7KuUlRM/t3U/bBcUOQeL3BdHnWwWKqtAG/TpImKhSiWjdRodKG2J62oDFAYFuxj/e
         q10+/w9whMbSYq6287Lw+lnabfkr1dQz1hHst0Sc1P3ILC+29uPBeAjvHTxXue0YkqV4
         smzQ==
X-Forwarded-Encrypted: i=1; AL+hErEM1/UX0XGeauOmMEFfl4L5cLxcPck2Dg/0n4brDMbG73fhZ/mM960bEd3/WYNiFDc6fnUPw6AGZPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dJkW5ZjTlX9qLSAm9ksYwcQCzgoZFg84z5ht3Ot1cpOt+RSjZ
	spmRL+13cGmm+f6kJ0KsAdkJpJ0lwIO4gbX2CuDD6WZccGYQc9/9dsWC
X-Gm-Gg: AZFdTZcZUQzhicET8Wdfr1I2xmzK1IJdhy5nN5iI9pYI6siF8fTmHuijYv7XNHaWQEB
	A3mpLOOEIP/EY95fhdYys8tWtvmfj1PWAflvr+l9jUkTF4/f7tzPtVoPWxKWbWEe+vKZ2k+nr4w
	Z1MoAWn8vyYWtoYVBI9cELA/Jf95PBVmmg9chAaiCwMFAGuTvDa9sl67ODc5UuouoOUp70Ie2CS
	y3+dI8i8+/9rxJiRzYoQmClU1wTxPSJK8deuK2qTs4PDEq3sr/LR6VLAH5Hr2Q0uNKuyVwYZzFx
	C7V8Ks1UonyW0YEo3zuCcWUem0NxDl25L+I7kGSuxvj1n3tqFMAXknKZfG70P+gRFLLUa6tTcfG
	vRrcA7KiB0LOxT04UKNgrVOoHryCcilOW76loHCUIOJ4FhUrOaVmXCVFTbJNLlIrKckmGWFhfOA
	Jxh8bpRqSIHZm2AA9ZbP0n2a6XGfpoLGBvXPSAvSXPVoHPOBRJ7+eG3O0lDtgzDa11mZuJhQUl8
	mvyO0xaYSOWsulX52549ge5Vi/PXFZ+mxTDZY/oUMG4DHXznnzH6nPQaP467GY1+edgYMeUafVf
	bD/T9SXDdAcQd28tmmCVq/R6onWM24spTjlP/BG+R/rpa3N7gIpSL5S78qF/eQg72rhbkKGaHQ=
	=
X-Received: by 2002:a05:600c:8b78:b0:4bc:21ce:1668 with SMTP id 5b1f17b1804b1-4bc27bf11bfmr63045125e9.35.1797005874048;
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm60761565e9.4.2026.12.11.08.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:53 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:16:04 +0200
Message-ID: <20261211161608.1773-4-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before
register_work runs, the work sees the service running and UCSI already
registered, and does nothing, leaving the restarted firmware
uninitialized.

Record that the service went down so register_work unregisters and
registers UCSI anew. Re-read the service state and clear pd_restarted
after ucsi_unregister(), and only mark UCSI registered if
ucsi_register() succeeds.

Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..74b7babe5d73 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -313,19 +314,33 @@ static void pmic_glink_ucsi_notify(struct work_struct *work)
 static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
+	bool pd_running, pd_restarted;
 	unsigned long flags;
-	bool pd_running;
+	int ret;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
-	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+
+		/* The service may have changed state in the meantime */
+		spin_lock_irqsave(&ucsi->state_lock, flags);
+		pd_running = ucsi->pd_running;
+		ucsi->pd_restarted = false;
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	}
+
+	if (!ucsi->ucsi_registered && pd_running) {
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	}
 }
 
@@ -354,6 +369,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
-- 
2.43.0

