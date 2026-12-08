Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769042;
	b=tS33XdBPdMeaPT81jNB+g+Q+uyLico32kWmMNwo0EXP1T81+h43uRIeCoiXXXHxAqTTx
	 bbYQZOq0sTys98gh6f6QfIpf4aJgK/NWewsJremBYoi6jS1+u0tlF4u6DCqqZY61QTL3v
	 qLkl8PR8qf0802x9hBZCqLuK1lwtthT3nBAzxBbS8W3AFPkd3P6o/B8WRYlLvSymOzbDo
	 sFNo5CV6MBv0jcOcu+1i4+9p5rtXhj3E6svLpHJmmV54JihBGO3bNpDy4T3fhhTnrWl3C
	 u488kmkhiLtOya1WFDXkfrwTK27F3KI8CiOt7mHFaWzpFCKv1pkoYtQOI/NQn/nMq8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
	b=xCWTgNDzHHGkx1MQ2jne/YibobXS9mqJZifTLO8Yz0YnksMr0zPwkWEGAeFuTcFUjpdP
	 7nW4GW3pvMRkccpRI6l+HU7Th41veeTBCZKtHvGzVbBTjI81l+sidUoadc5guu1ru9PMv
	 7bVu5pY2bon4cLEQZfwTSgWLwP30Z+gRYEgLjERPvHPYfvHG9bfbo2SrvOr2iZcMlq593
	 AjlKS1XoH5fdOnSrgUilvnvx2aTwjtiKHQFSdlfKxWqTrHWRLD9alZpl13lQgOZvaRuCZ
	 RQV332xrmYL8ehbbLkSsgUZVF6mSraSYaml/RAd66vUTRA9p6oocLI90NHqvZbf5gvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMJGuVeX;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5F5606A32F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 22:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5F5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BMJGuVeX
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f07a960666so1249095ad.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 14:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796769041; x=1797373841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
        b=BMJGuVeXg5SEJ445+LPQBAw1k8mq2DdN4e9DKkBK2tLVLaYuFMxN3gvUl9BYKrnm02
         qWr7IP7gtpTAZTHnni6olrk2YMt1jVx1T8fxBoNPk5ZzeXIPFbSjNySUUxz78jdfWciD
         +jIyUOriHLH5EEbFa/L/4UqAiqUkvab/gJBGSsL8sqVGJxv4+3EF1Ydmzv9CURA8MJMp
         MU03G4DxC+ToGRTn0sSRrwo9YfgsHPCmNtShMoMyaZcJxAam/s8V1TU4IJluAfU7eGo+
         PdAzZFAXxQmCaOQioz4n8PNW9f1ydgXv6sbc8OTN2GwS2GmTh1lmtd7AY4dOA+stBYo+
         XrQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769041; x=1797373841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2QMzIjJK+w0c54m7Ls0GLMVXXh+PSsU1d72Omced5c=;
        b=sGLqS7e/MteSkQpQGsCmIA6p8UqZWxkDI02FbY6w5U0fb5LHvvcXEo8wtGM6xlpLaw
         AnhEf6twS1l53L9Rncu6NnjCwrJd/ujH+FfyCrMdqm97BauFIR0WmRCni/U0wLILVcj6
         CEQBndXgB33BXfDMX6oAWqtGA794KtGarCC8iCMjEZjpFKYGPJJvyBpP/JVA+YcKD0hr
         GrDfZH5puFLl7cvzwqYIcLBGB1IH7ruDFLz0hMv+JxmEqeq/HyHQwSRrFaMhiIDMfjq/
         86PVcyQYb7iQwq2cPYCoAzjMB4G4/Qu5npacUZC+Fqh/LRK0jRMXJA+0Y9RQ4BAgMuaI
         MS5Q==
X-Forwarded-Encrypted: i=1; AL+hErEgeCCeNb4s7mX3eWCxTt3L7eUQ/LxYkr2oAZvzvFrNfx2uChXtA9OlNaN+YtD68Cv7T0MZ354bxZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp3D5OEf3iIhQjLuVf5uFF5Ujf0n5q1feg3pNbd7abUh42RqMU
	kjGKkn8++CYgIe7j57/xrEBrA27c0Pf7qke7E5KWqQaeGkQdKr3Vqt0z
X-Gm-Gg: AZFdTZevZzncwb8TqzEq/kuxBrSFvp6qlJde6bZv1ZvDljwDFsOxUGVKwb236M2GfaK
	Cgo2ZyyY5Q0FVDSRDhtFKXXAwKKmiIuimBjivKngh9IJULhHRChlroUxObuU5XwNgjehnqVYzbP
	IXbsHuinrcSuspSNSDTUEPq7naAVQH5ryOTK2HFiuxIlvwObBvZ+tV2nWuDmhpSVQDwj3WhOQd5
	yl/n1mh/JVCu1Mr/9v7UWHQdPRgYECEpnap7wGsDwnHxmIEYj2Ec4MTfIrjO3mdzYLdbWoaTBOZ
	MyYc7hFtWygiUrvzZEgnuUc8tfe1YreyptDzknJHjU/c9smZwwqJ8U1jeYg3yuChGhGXBQdN3vt
	n377WYe+bmWYkArRWUA+eNS5FQwRBRM9Tvs7NyLLGZgMp6806TgijhRfP/+Q3vYdURhCe1be+pE
	pGQuOZpX800P9XFEArFbBV+EIYN5FjpzXtqcDI36gEfScYdXTZkicHmYLY1dPpelhr10oRACFS0
	poafQ4E3FpRGnmw3/XVbEdiHRgSnXdqciGhSGgIQi3ucczTmJQKvFLi5NJWo7inRXt1gW9p1VY7
	b1OGv9V24WP4H6THSw/zL5DtGV8=
X-Received: by 2002:a17:903:388d:b0:2f0:345a:25ab with SMTP id d9443c01a7336-2f42c54a1b0mr7022575ad.59.1796769041374;
        Tue, 08 Dec 2026 14:30:41 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm2910665ad.23.2026.12.08.14.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:30:40 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Minas Harutyunyan <hminas@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Felipe Balbi <balbi@ti.com>,
	Paul Zimmerman <paulz@synopsys.com>,
	Dinh Nguyen <dinguyen@opensource.altera.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>,
	stable@vger.kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH v3] usb: dwc2: gadget: honor pullup requests in core_connect
Date: Wed,  9 Dec 2026 06:29:53 +0800
Message-ID: <20261208222955.23724-1-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The connector ID work initializes the peripheral controller and calls
dwc2_hsotg_core_connect() even when no gadget driver has requested a
connection. After a host-to-device role change, this clears SFTDISCON
and lets the host enumerate an unconfigured gadget.

Check enabled in the connection helper. So the device will keep
disconnect until the controller is ready

Fixes: 510ffaa48eac ("usb: dwc2: Initialize the USB core for peripheral mode")
Cc: stable@vger.kernel.org
Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
Changed from v2:
- https://lore.kernel.org/linux-usb/20261110070627.217946-1-inochiama@gmail.com
1. Apply Thinh's tag and add Cc stable tag
2. Separate from original series as standalone fix.
---
 drivers/usb/dwc2/gadget.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 6c8a9f05fff0..5c8e85493289 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3664,7 +3664,8 @@ void dwc2_hsotg_core_disconnect(struct dwc2_hsotg *hsotg)
 void dwc2_hsotg_core_connect(struct dwc2_hsotg *hsotg)
 {
 	/* remove the soft-disconnect and let's go */
-	if (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD))
+	if (hsotg->enabled &&
+	    (!hsotg->role_sw || (dwc2_readl(hsotg, GOTGCTL) & GOTGCTL_BSESVLD)))
 		dwc2_clear_bit(hsotg, DCTL, DCTL_SFTDISCON);
 }

--
2.56.1

