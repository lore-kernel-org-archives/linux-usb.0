Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026392;
	b=TVESyB7vH6Oh98Lu+HRq6o8Z0dA5nsqUHSGqj41A+ALuSHSsprC7/7aIY4nyjtvdxZw9
	 WGmxH6UbT84DaRAL0SS/GCmmRNLzdWoXVOk/smiWbn6ldjAF9TklOhIIpipmUEukmgdyM
	 UZ3qSxTC8KMEtfpgKQWlwEwlyXzmF9yVUs76Ph3INcbBJGuRNMoVT7dM5w03ygoiBin4P
	 6pOIdZ09FnmwFrDNJ7xPPmFgJImQdja0tsUOG33JZ8QNUPPhBRfSTxVyV3otCrMfN3kuf
	 hHMN2k+OztxLrtWEycBu4iASKlOAMobD6WuAASx6Tcp8OV49ZKGBgc0dhxC7XaSYnxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
	b=hRZqqTUgCc3pXFWFBtNEfnScQ+sFCACeeunMGb0PH0KFZFsvjz28Qg7gv5BMHmUzlkuP
	 lLrgsofe0Bq70HFqkZA1JTfjtqmNoIF4pbLbqoUpGcsW+4kL6AZqhi1vAYCjYJ1DpetEk
	 ImkyCb0c0rkBwWemq36iUG91J/wYGsjcOUK3+psFfwNxfqmQTyBP9X29E+HXy2YIbLRXK
	 VQ+/klVBxnqFd3EfS1WRRQWe9xQ4oGPutoF7iGuwN3GHyq1dQlUwmMCOE8K/hDdjkLg38
	 7f/FS6g4FBnIHpMmzEPbOx4aFMH824xfxVc2Rrp7A4S/l62OVt/B2rEMA7bMLTl0ClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb5dywVf;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ED8606A31F
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ED8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tb5dywVf
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1091098f8f.2
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026390; x=1798631190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
        b=tb5dywVfDDKBvMcQlNJAYKKc0wSiMniQ2jWmkn5rBdWCJ5SQEv4SpI5CD1EhBobXkC
         Uv6fdD1tg70ESaIKeHH/jZIV7fP6NJ8ooPHj2ixupIqdsj1HKrBE91vZicWI5QUYOYkY
         jsfE9CR4A6Ssys0qqijJ7EkAFG8lmzPkBInVN1Bt7jat37604u1mrsToP7vtRZIBhwHM
         jUsPuTJ+T7W8wG3hFododrZWZjsbjTo2npR1eWIy8FV16sfN+c1Z/HZX+jEJu+r6i54n
         Qi9HYLnT6Oitq2RwD8hhZUWEVgOK3YZkBkYbR58sraImWRGEOtfRa2VZQo3YzZyp/fvz
         4QEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026390; x=1798631190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYg0k3VDC0fvogruTZzpq0+2yKRovsyxTaZu6vJAdIQ=;
        b=qLtoP673bE08gseRUmAzGhJ1AyjzofMmzupPoTruwwFmQwZk62Fdg6oSDbrTslE3hM
         Z0wRJwtc5BKzWYKlSZS6BPuAx7B/L2a+p2d/poOnzGTb4YK5QP7GJr48/t5Qt1svbQZw
         nTp89B99pNDgSrC66MheRudVzqAVtDAOCHFSf9v42jONyhb5039pcuppDOjNAfdZVJvK
         KakdK73zzdz7kJ9JXkxMMHlTsmIs3w+V9AmAJaraRJuuEBffxtJPLlN8FMU6jNbljI6k
         ze6WyfW250EKsFEfHfDIZSEhzFZ99TsZaGYt/1V4vgOiSSGOAkEdQeSIDvASmUvFTDru
         EkUw==
X-Forwarded-Encrypted: i=1; AL+hErG7npE4wEsjYv4LdE8oGPhTVoGH8pCc2oT/PFUq/qmC2dFW3bBvRV+Hh30JOAsnSsdoLT8Wex7NKrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjqJ0g+mYwUNWTGsSsYutMVGvKb3vskRkivZyATrf7B2uwlSwO
	ikGOExvPI/8M3ba8RX5u0jmCuDOcXeeUEkYTCVD6a3U5r3FsLNN8lkYY
X-Gm-Gg: AZFdTZdV8OmXFhBUb0ejk9EAvIxBYvjjan62UFv3aYXk+lTkfXaDXNZFBcdCctD5UL8
	LFLVyTaYZZY1ZihR2V4OI5UhuG46I8flPr0a6yT/7GYG5E9085e+X8wkw3qm44Cx51gJi2dVOld
	TbwEp7mDzZg8nOFgMVjyU0bwJW9w8F3UP5L5uWfY/ui3RPCEpQ1urL6Kfz9mqX9fVP0Bl7sv429
	f1F3PLbaGTFouDJHIVN+oVbWpFJG6H0UiISwSA76vCdpQ3o9v9VdK0hvEO8LbY5ms3odu5bgLDD
	uvE89HU6chybdbH4rzFpyzWZpQakPF6+yaveZsvqKCYJ+pZHO+OmZ9dqNBupfGl9isuvqgWrhjf
	RvRLg1NS2+olRyNzMGKMTOitYWlWlaixjiPNVE3Rgew8IwnpAcx1IJWScIfdIoW/7fcr6ZYp+YS
	zJl+AJR8ZQvQGa+DSGVQHh8MiIvYJuNUCwm21WQT3rBTZkRUHPDhJ/tm0RlYyrSRkCv0VMWuFXM
	AkjDGaKQRdMUE/kTXlT1+U22hyx3kZj4gKZLb84hbRBUOdH9n5b0Q15IkuKCXbBBz5VQTr571Hg
	E62OA/eQzxbgg9T4pDIQO94coDDGZ4isTGzEDtKwaO7DfGhhZVlNT89w0/aywRJJlkI1N+rRZgF
	JE0EwMMcdg/a8aQwGv3M=
X-Received: by 2002:a05:6000:2381:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4f00dbfc84fmr9498664f8f.14.1798026390097;
        Wed, 23 Dec 2026 03:46:30 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm9379339f8f.4.2026.12.23.03.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:46:29 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Wed, 23 Dec 2026 13:44:33 +0200
Message-ID: <2bda33da3cbcb4e0a0452027c801bf1cf661b795.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

