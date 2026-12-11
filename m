Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005843;
	b=ICxxtWRA3VC5u+vfz20lKXAEJvUqhy2mshjzQTKA0rqKqlelXQOnFAd51fHOrMs9rhmQ
	 3/DHqYKj81/wSGfhaKuuCLwgAZJqKi0deKXDSPkl7S5xQ0h3FSDfqu/AcmjWYLuNjDQjg
	 Rf97wwwNImV7d4Cpi38vqmaaZwVUDY/Epq/d0z/HylCQNkehwiy7Fq6siMrU9SeGfvUWn
	 kQCcdVuT7xDwwBXkjdQuk0VhVQC0rxS7DdJb1hwueUBzEYD9phleHEsp5rl/Ro7znchmR
	 TfiWkUCp0R6wUIvp2OY9IoD5p4OZwE/OL4pPvW/7T41hloJcUKpdEyVeMwSS9vjGZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
	b=Zw4PcOjaotgKgJ1e7ed9XBAxzJ94FMVySrauMp+0IamJtZhOafGZOECikbucxKGEdZkL
	 uO4Bh+nWn41n5itZO9eEC9qrlukeA9Lp1L0yKqreHFzs2wNTw2TKkEt3J8il5bHpCD0Ec
	 sdQ6oyTLYeacWRr/z9TQhewBcjPkV2RryobOS76NzHlZsP2c2/sYIYGlZqQh+D5Vcewin
	 q5uAdO6MWiryT0YJPMrxgyGaw4vawYdPeJGB5p5HWo+fJHamDgTEwuy93lHfaW27PY0KU
	 dr3zCBOm8mUwGq/Q4L5rlEofXKK7rFxMH62Cx939b2TQ6hQQKrrjQUyZc9fp6wNA8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD91606A331
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD91606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso9936685e9.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005842; x=1797610642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=rDhUC52y6ADuTVCcYz22vVA22wb6xPpwLw6X3zQhQ0N4CqqUVvg0zo7aD8zq9/m+oY
         0JfYD3DBLTF76mrgtazqj4csdDgj58xK6jYphDJFaqhLH+giks4WhSydEA20kmh2AecG
         DWME+3d0ySyo5zl67D3ScsXEflaP/znZplkMjwdTodyvYpueNvLULnHbEqbOLmT72xm3
         YQ1ACIm3x7hG9fFgWoyRkuBoRBxxFUb/3KCWYFhJWl97ubYqiDe1G84eP/GiXwZLAIGf
         kOWg4UnMzet4ISSVrLZw93P2+ohY+YIi7oRDIbfANAgoxXgIzIs6Dm+wFw3kbtlTIRIZ
         fVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005842; x=1797610642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=ayresRQv33esIzEfFqY4WZ3pk5aB4wepDuLoAjdbZRCM9uiG1Seu+R2nZ/+B/wk8mt
         qgg/V8L1ISENE59ds/zzUibz2DlQQUxE/oC7BkGFHHCvYBsThdL9trbx1GkkJvOzxTgI
         ODFXUXzmfSsAstzN7Seu5OFq0n1jgdXHsCzocZdXr00MgI5zo2AabTM4K3LvEIvSCWPQ
         0vEGI3ktrISpXzmz7NtO89RTXqAuVFdpy5zTnv3cUn0zhgTDHBhD4chi/+xl8zzIs+fy
         G78d/K4gufxlZct0ZrxVOX30ecbtzTuhmXi9/p66rhhqXii/g1HjdYPOnNBBOMP7Wcz1
         si1w==
X-Forwarded-Encrypted: i=1; AL+hErFl9l0Jl6mn2HtAN38WYsUkEgBf6l2TxjxKDyMfd8UG0hOpHabkuiP92N8B/t3lipWXVr7hsJQD+rU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8kc3C7ba+whQBichkvBVR/Dxo3raDd8z4Aj9PGLIlIGmNHonE
	wncGzHvzVdMhgPpM4ZE8I8775EIDK4vFUvjizVCfkLiSrKZq91c7aLul
X-Gm-Gg: AZFdTZexd+AaAOskP5rnT97pIphiQA3vJ4xGNafkm9iXaTdLU4ja8IA3uoABKZCtZ2h
	MmZ6Hj63g1C2UKpLf2hhE8XHu8OkQ1l3aWo+DlUO7P+nzzYb7QwPvDe6mWXXH6GRpMbRISEjKlp
	0kaETmzYlmrWWg/IMjfGs465v4+qVJ5+v50q94UAUjIp31rgNmk5ZHHcA1DxlROJbM+zHI/Xo1u
	VxzxLD60QJSjUD3ell6YttQ1pRpP8PvC2Hh1zOA2J8IxivYWNJgk5j6CarKqK9s/SPf3AAnCvui
	GlS+t5BI+zdmys9+dMC+cRN7XdkDaGy+NLvJsdrTYa2THMzXu7XQnkFNz6SMaLGbTviX0ibIvJ1
	dGvnRStchf82ho3yyxDAZClZTrBnQgmBLFZYWZFKF3K5EFHuHrntKL3WHaJIyOdLVsS1/lpBZO4
	N2mdOQsY5cv+LNDSJYeDioZdBDEWjJb1jS+L7XrgQVsedxbWxCj2heBRdp1icZ+mYyik8QQkpwn
	DfVe+hvuiNW1M50Yx/PmUd3xuurxB3sPD7hjeDIBWS4RlxqC3iY636v27SmjxpsdxbZB94zw4sg
	dy0WDsajYyVFRs63vsliLmcdFmN/+wvjAwqS7wsSGmzM7SK+QgNE9HbryZF46RoEUwr9xh/lMQ=
	=
X-Received: by 2002:a05:600c:4e51:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bc27be15b2mr56793295e9.30.1797005841711;
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm48067555e9.11.2026.12.11.08.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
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
Subject: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 18:16:03 +0200
Message-ID: <20261211161608.1773-3-tvlad744@gmail.com>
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

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ea8a8972317d..e1f11f7482f1 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2442,20 +2442,18 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
 		ucsi->ntfy = 0;
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
 
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

