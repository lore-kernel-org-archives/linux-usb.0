Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349762;
	b=YLefPmdcOd9w2PGirSKUxLpKMe4aC/jx7wzp1BbPQVgJHdIWOUt5ByPPhpg/RKrazczS
	 foIsdmvRLpst1HwQ4rI3XbnBr2JDvmYHVotlgNCzFSx6GN9PDmWRpwkkGhzsyRQICGGfC
	 2gk9glQqQPc+7mbdEXhfwSJHWfnQI+4H0RSJRxA1zppva16twYq5+QQfkYFwoKxWUeu2X
	 beMNeHDzSQdGExlmC6N2fQEa6yyeEnic9w0/fafFonyEaq/7sd+QVu7iVTSfLcRV+6yry
	 hNylM3jFH3iKe3sysJmmCOW69JoPWT2aLg37NsodJRfOtZpu7qgpAyZ6wCjBPdY1YfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EClqPOfgP3kQFAT9Md+VhSKBJuhEhv3KJHUKIwea+hs=;
	b=25RAUvSXqV7eIcxekF3sHwUMoaNR5c/BWNXoRbXh7jTfaPveJkQQyI52s75WVs3ALbCB
	 bszO4+ABCYguKSpnT8L568YpmXS0Yyi9JxjmyJ0gIcc4GUTS7pEwbBbQhveOsdcvbQh8G
	 HVkLKlQJwSa4uqoWcdYVVlXq1xX3sLHMDD4na0o6Ci9O1wmyyjvq4qgsrzLmHJnl0Jt5v
	 M79dj+UFnnZAuuj6SsiJyXEOETf5sPYff1n54pHsaKGyq1JSe/ANJmQmXvB2FauhVQFQB
	 D8RjECInFIu45mMYPf3FFq58keZdIpBCxR3/0soToitjXdrBqpTERnv6tPHMN3ydULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syebm5Ji;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B35E606A322
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B35E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Syebm5Ji
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso641896a12.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349762; x=1797954562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EClqPOfgP3kQFAT9Md+VhSKBJuhEhv3KJHUKIwea+hs=;
        b=Syebm5Ji3umRoMQ0BsngP9hqzdsPaqpJtlVNkvVDxP6boi523L59sYbK7Cps+LYzbQ
         cquEmGjmW6tggTzc+Zwxgmh8ENynz/8fHXjj0X4mTuNISI1987ZZah414Wk56CKSHnce
         ynjDoFU+jdxxVeqr24UlXxNBcgTdCGJC7ek/rvjfhzszcAZqDIdQigALw87voPWMjZ97
         Ox4hvijv/nxnxoyFrBJKM/UJewGaQvjr+vnoK30/uszEcSp8q/+kQ/7Fyhp++AEY4u1H
         NRtlIKVbijDbkswoCavPcDFGgPYaaHvn+NvwVVqcgLgAiIX14PzjmD4DXGuu534dHVux
         zoEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349762; x=1797954562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EClqPOfgP3kQFAT9Md+VhSKBJuhEhv3KJHUKIwea+hs=;
        b=cMFmX6KHn1TBS3DPGqSI/lGb7yWu/qTKA2Dc4W9lLLx6Vm+RVbActagdmYbb/iPVQI
         gmNx/tMIU3QPtwu4MPkhoiX0PXBuZlZtblm1CB+IqY3rnato5vF22mzLjBmftmwtnwP7
         fVFJHQIaf8VZpfOwKPczeEjZD7z6aV5wVWBDltv2mlvMuvZRhKQXSky+fvyFB+nolsYg
         I6u2s9vtum9vX6mCULlQhXObm6BjgNBwlhKAIikxB84M1qLzZG+s0BkOqSuCOKw092vF
         SCu4sbV2Pa8Xqeg3k8lpaGNZafSsMFy5lfn5YI2MIFTk15P1MeRB6qwqSnPHoQtesR7q
         h6Gg==
X-Gm-Message-State: AB4q+uGyMzuOr9HosAlnEbQhm15U4c+DZua/MUox39cE4IcRe0hOOwOX
	w4jvt0/4v+y50KBLxIeZ6E2LSFEg2oQIqA7kPVun+DbqyilejpKeSlDJa91S+GaYCCg=
X-Gm-Gg: AZFdTZfsb27nVS5Z8huBMx/HSb0MuBib2qGM7LaQih0iHKxz8v9bYQO/kYBuJ+7mimK
	eVETOjE/CjiSkLKd4+6eCrVnSEMJenOfB0qBV7h2CBaXy3//W5M6giO2ywjMmBfKF4DzzUhsvtt
	3bSAmYdAZjdSJBU3EvQd5TSqmt2SEuCuPOrEf8Ib3bPczjdG8RHPZ0amYY6HMIWBiRbBcbX7ttI
	cK6TlGkh3CKKxyWpylDlaDFYleTCbZSz3WDP6r6cUH+ct3Q85XfXXtLX+83kq5Z37GqktacpUze
	x+MhzwFC5qlJfjF4EcBgoNLkgWWPkaGBjQsuUiKs3FYm06LKNC7t8IRNtjaL3bT4oehiuzZGTBz
	JDQN51OP8xlGIx3w5tPQJT8s2uNSJWFSSgfo3Fm4s06sGgo2TS+yLb/DSfQU6CYjL2wyuVKyykI
	RH+GZS3t/8SJN2xyNBVV6p+EkjiGPHWU2U3snWMjI6dWs18dp3Gc2mK65+uiBP2k3gXgJpWBHde
	a97NsPG3yrOzGH9KLsaQw7DK+cSXhqZHhdgPuD8B/UKdwr/TAqz3GbZifIjZshXjqJlbb6E6n2I
	kZ/JHPTqgWgKjTu4TvygcVulNZhUQK3+MSjVCTBfWNhawMxdjMT/ypI=
X-Received: by 2002:a17:90b:3901:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b8e9fe1be9mr8757584a91.18.1797349761556;
        Tue, 15 Dec 2026 07:49:21 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm4792631a91.15.2026.12.15.07.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:49:21 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Subject: [PATCH] usb: gadget: rndis: fix typo in comment
Date: Tue, 15 Dec 2026 21:18:35 +0530
Message-ID: <20261215154835.260206-1-mahendrareddy0435@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Corret a spelling mistake in a comment by changing
"Comunication" to "Communication".

Signed-off-by: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
---
 drivers/usb/gadget/function/rndis.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/function/rndis.c b/drivers/usb/gadget/function/rndis.c
index 0a89bb14ae5a..0d3f784dc945 100644
--- a/drivers/usb/gadget/function/rndis.c
+++ b/drivers/usb/gadget/function/rndis.c
@@ -731,7 +731,7 @@ static int rndis_keepalive_response(struct rndis_params *params,
 
 
 /*
- * Device to Host Comunication
+ * Device to Host Communication
  */
 static int rndis_indicate_status_msg(struct rndis_params *params, u32 status)
 {
@@ -1199,5 +1199,3 @@ static const struct proc_ops rndis_proc_ops = {
 #define	NAME_TEMPLATE "driver/rndis-%03d"
 
 #endif /* CONFIG_USB_GADGET_DEBUG_FILES */
-
-#QC SPECIFIC COMMENTS
-- 
2.47.3

