Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959928;
	b=4Iwkm2plqJZPKmKkZcOYJJFPLZA+cDCzqLjjcrY3McTqelXLc01wxKXeR9kh2Z/oxJ+s
	 TEhLbL94M/GvPx5UoCXh1hBhwF7y83D5DWIVD1sh+B238HLAjNdpVYhogQDuU5zAxVsfc
	 KYni0GMZ0EmJmrQHY8uzV0PcHenKU9JP4RMh8d+GPQu8aCEcaMVaV+yjUEne7hXJ0Dzat
	 G6BKzUHIjMLCNecioCjUbA8EN34UDuxfzLPxdFNqndmUjo3zU2m6SBCtKGhV3jShx546H
	 zqi230dta05KJoeHemCFisBZI2tt2sGCAltREJfPrlbjHzMPxvvCnPbLBzb+JYJv25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
	b=HaxzWv/3VWCZsmxhGRC0nnOQmgzd2lUE9NCIJUNb3+sK5ePlQ60ed/Tl6mLeeJEwOmEr
	 /qfH6Gkilja2UHk5rWm/Jd5Ezgqh3bOkLEZ+CHTAygoXREzguAxeBhm0i62bPNlu9VzFA
	 Jp0e3kJ/FO/NVaRRq6ocY/m8x28qU1BrfSlyQ2fbvBV7z1+qeyP8S2vancE3SBmun/lWt
	 aiMlcy86pLcJ258pbshB4kZxcSXDJT0ZihGuYeyPpmBKWRpF256/zjQRdmZG7xjWAboxe
	 7X7l8bokTavac4k6+qxlJY2EKztKAOehb2kq9czAkniWbHfXJl608x7SeqsHZGPzcWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UneobUT/";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77324606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77324606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UneobUT/
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7474690f8f.0
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959926; x=1796564726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=UneobUT/I1DQ4ZeCqfQEfO60PeoODsxJ7SWM4YgwirXww4TotEcBMrokYtScQ4R0ZN
         vED325a9uRFXXJmuugiYsADTwYVOZ0e6iXzc48Kvqj9m5lhiEahF16zRMT0nb5+jmtWW
         ysVgOQhFgoN1g288tcia1LXe7cLATYNisItU7eX4/TwvNYNzex8kI3Iy8ppH4asAR0Ly
         mj4GBKhVsJO1pGdu6x2js2m6FT/q/jISH4O1oP3AbFH6ViQm7Uv7MqMLFD3Bg7a9Ob3B
         LNVflFSPloPxwBKwQsPht6O+wT+5hdM6t8931grvNWNQRxWmm6dcSEG4icaE+Maae/Pj
         rSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959926; x=1796564726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=GkrZWUdaNJh2KVfP/89Zw2UslOXHFthzg6G1HwWOlvkLCoTE46xmLKKSCr1dK+kEsu
         +yDeUaEJsT+1X/iHXstHRXFXn2STx9N4zMFh/xiRMc+m6XNkhrjc2YcoijoqcNiMEonf
         pJ9lxwLemJkq3x4rHoNYaKFfXHqbQNYYzGivyBixNToK+9Ghl+brDnl1o+WfvvFLmTsG
         J1fzR+1yHXzbt9OYCXyFN55B4ztb/x73yriP8qTzT7TabrulUIR+6X4KQY/Oru11V5wJ
         pYOs89bpKtwiJN76HugthA9ZYwaLPEu+OeRxpIkxvswZqPHHREvtW4vh+WpBrYYGvTa0
         kPSg==
X-Forwarded-Encrypted: i=1; AL+hErHds2uSBdKgmqAxyNcRevBexwE9QlIBdQF4a2gj3GqVgfpWmreKXC52+iajG6wxNx28YRZkwOZ8uy8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9o/bhKzzZa+ohwGIyqRcp9pUF8+7HfSJIOgymhqMsozapvAVOn
	z0aNmtnR60GZNat1IloQx0uuGBpfFXGuZ88THiMpEgnlQth29v2Ao1Oz
X-Gm-Gg: AZFdTZcC8AoZdL54MAMYaRCiG78yTYS/LkfTX59w6yxobNCZpS2VWWoVrEaOwg+WJcJ
	Qs9Ga/n1qk1Je9ESpa7t3Sk+ktuH+COXQKo63N56CsIATsT9UOsdIQiNZSr8Pgj/qqpFs1qhpBU
	JWYhhteRU9kg8LG+L1rwMs3Gn+kqtl0k6rbhs5N+fgLsg2ZT2FmeAj2WAYmfZfKPSdEKMMVyd2b
	c722qco61rot7+j65x/6ML73PyxN2CECRrihDTaYNBVfarFHfFZdNP0Ab6WOKlGqJF5cOjeKWVf
	JJwcLBfLOZ9eAGjgK65ZAFkYeBc04BhBNe6M7c9PKsuw3VIR3yFbMLMEFrXX+AztA/Wn7tPniap
	TnyMkfotnpIVQSp0+ud9lhXaZmQ6t2piwEzmfOKDOX1OfYibSVD6ha1TS6DzqQsEv3+loah9ISH
	HcVqdvXEdiEHGtlRZlYZv+DRszeSCJ0DzyYZijruQYiDjDlqSHhJO8vI2/0a1XmKs+rK+YqR6UH
	U1DItm+nM9OnwS8y2hwh8P1FY+IjKkaP393uA4vBUs1Dq+NCyGStICkGkxAANHcygNA5GT+IJJs
	6Ut82PD2El4jQO93NW1Qk7XiVbet/H3S7sRNfqeQH3d1wdGo9BtQtS2f
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr42707817f8f.57.1795959925740;
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dcf9sm57880432f8f.32.2026.11.29.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Sun, 29 Nov 2026 15:44:37 +0200
Message-ID: <20261129134442.579-2-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before the register
work runs, the work finds the service running and UCSI registered, and
does nothing. The restarted firmware is then never initialized, and no
longer reports connector changes.

Remember that the service went down, and register UCSI anew.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..053571027182 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -314,18 +315,22 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
 	unsigned long flags;
-	bool pd_running;
+	bool pd_running, pd_restarted;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
+		ucsi_unregister(ucsi->ucsi);
+		ucsi->ucsi_registered = false;
+	}
+
 	if (!ucsi->ucsi_registered && pd_running) {
 		ucsi_register(ucsi->ucsi);
 		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
-		ucsi_unregister(ucsi->ucsi);
-		ucsi->ucsi_registered = false;
 	}
 }
 
@@ -354,6 +359,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
