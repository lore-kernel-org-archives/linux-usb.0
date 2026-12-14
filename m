Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254554;
	b=TQKCub++QKRRzccOn6H3Ymtvzr647YTRF2TWBLmlBjAy1zldsEHrUyIz/YXedA7aduuq
	 GT6YT23awOOcQJMUAiXFTtjqrzOrTBbjEqrykl1nGW42ZHP+BfaRs9tiby3zzV14W/aOk
	 i6jL1+z06mbY5MwxMkKq+2pHVSj2DLg9MTGtB1CdJbabji4o0Y/deDuCRoRC8JYkcpE3J
	 w3g7+y1WNVa0wQ6wsLIWtkVGmZXRR8fH+MS3cUUIMyl5IotNYSxNM7eb5+Y+dRPPOPi74
	 c1/UdNo/12mBnR/TEpWBBnlGahs5h6SdJdX8k+23uMImtCSHlHeGDpaiNmdo5zNancA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6gwizz510kpjIquVQMSnSBq6R/Jg8Ht7R1w7EfhYqaU=;
	b=fQN6Jikl83LxlN7ugcYZ1t0D+e+4HJ9pYMVtUYR/DD2bzyVXewr/Byptdr5o+wp5mR6a
	 +CYka7UN9aQ3i1XRRro4UhFBP5o++i546U7JlLJAjEPzAZmPgbm/T0+T6mV8MjoIaj+D3
	 O31RIF5QlCguBDo/fbY7/929n9wClFCg/dgwhVw+ZenWpShIb78t88eHBvDb5hjwhFQlQ
	 lLbyIAL6zQ1XmZ2kHRXy6+3jhmH0RGl+repolPG0opbKpyny1QVme0FVaQuu5hV5O+7qs
	 jE36k+N9FD1Gb3A40fVE2mMlBqFbwfkn3N5gE/9Xwov/x4V6WhmdkZW00P+K/45AdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbqIDP6v;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26331606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26331606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gbqIDP6v
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2212369b3a.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 05:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254553; x=1797859353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6gwizz510kpjIquVQMSnSBq6R/Jg8Ht7R1w7EfhYqaU=;
        b=gbqIDP6vRL7r8HjdOVTTYrjcFLi6YzIxGEd/qmI21ydG82aPTnpVU76ADlbVJSy5pj
         IX1HezJrZBHaIR5SiqWObYltAXmz8nJVIOStMPcrqFQL1mMPOR4cJMaOnJJbS1AugUrh
         WIWzit2Xc29vUKSyILUqAt0Fymn73rx6tfxksATv1CGxNCKdFms/XnyJLSXHH3FBozKt
         cLsMPLmYZDUj1R0KiZaVy9JHaCIT47gJZcm2StG6tXZDtsNaxMmsJFGC7TQj56jTTrNt
         wk4g5UFsPEuapLggeJX+TgUNGV5eB7O6yNDHhBNEkj7g+xoi1jpYXT7w1E/GuslPtjIu
         ciHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254553; x=1797859353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gwizz510kpjIquVQMSnSBq6R/Jg8Ht7R1w7EfhYqaU=;
        b=y5pzfPDOcCCV1RJnD9SrYwcFqxXkoCuwf5lUUze8l1wsnDjRivQdrL0XxJ4OnlmLDm
         AKQPgWl4WkbDRHchqaGORr+oQDQiaIZm/hTkEh4qBNYAY2pmUOvnlY0kpBj3orMdrDnD
         52QdMKOyGfO/bEn+7RGZMhrbMBnk/MyBjBrPl/ZjYdWVeTM2+5fHUuauBI88lWnnqxx6
         Rg18bz88LHRtFu5nevx4O0pbqHnRj4kM+Fk6GJj44BKguK+0+PG4V2cvilYEVDGSulFE
         0Pd5HHGVeiPljJB3MgGPMzuNl17TuBHKBRuGKzn3Rwnf3meP9DqQZ8LxB97C9RH36Vws
         RLHw==
X-Forwarded-Encrypted: i=1; AL+hErFjkvwclmQ1WK5+likDSEi0MR8cgss3ZSkYb50Ypo6cCesbV9co/e1CjENgpvGrXwKmSr0z/4QRdyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxE86JagAcqKIOclxAS4bO5Z+2X3jbXck/IOaPMk5ATVR4zogE
	yJQ+mOlk2r6/fm/lKM8jXxDXYQyfzg0JN7iAy6s7G5SyIC7sTI+eUSF2
X-Gm-Gg: AZFdTZe7kqARVpdnULKq4h2ioojXuTzxZnYeuUnXac5cwyBDh5gzSiTfWXI5qlhU1Yt
	84WcA04vuFPRLn/eB059+lJz9f1tWSnDXPTDtPUggDpsTt5WHjo8PlfvxB2OsnxN451WN3w2lK/
	6j+zyJ3Zodplg55N0D0Y/2VaD7fy9+u+5sUQ2UDutHt7obvq3LhR86pXaXDeknM9tIaPvbk06tp
	6VSvbxtGaK6BhBjDSwrXDR/P7QE1A6AbTdYc40p1lFjSMBD9ACCgL/700Szm6P/uF0g11v+Jlq8
	cLIK4Jk7KdgW9uyqozcNmcc9yN1lorZhBIFxNTLsECJuWzV18jDVRRrRgWmGfjKtOQngsPJQ9TM
	22IJUTrFwIn4qiF1+/JknQyprSN31mJtApXF9FE3CeDTy/ZvIHE1QxbinA/P1UoscqWYqZ8CMEF
	i28ALCxjMdbskU/+xlxsQR0NQoYnfLZb4io4xyF0O36I3fpb7mcHYcJoWzgF+Z1fuBJt5hrt4EB
	rhvQz+XBZhZgINDOhGW2fU10TZS6mmG5ZGYGjKCMKzWUPLgdMEt+khtMKEXsh8Ud9BHiJg0tg0i
	LCbSzmetSrC+MKdriWeQYwEceWYgdMu/sjis/11wwJKcDuKkKyVnQKNKNEsyTcK+0zT4Peh7Ede
	Q24E7tq7ECmMSXKzwMZIYjDNMHWCyAXNPRfde21Df/M46VHGawn5bygIMxco=
X-Received: by 2002:a17:90b:57c6:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b8e05bf154mr5736615a91.10.1797254553328;
        Mon, 14 Dec 2026 05:22:33 -0800 (PST)
Received: from localhost.localdomain ([118.100.233.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm16794843a91.2.2026.12.14.05.22.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:22:32 -0800 (PST)
From: Mohammad Rahimi <rahimi.mhmmd@gmail.com>
To: westeri@kernel.org
Cc: andreas.noever@gmail.com,
	YehezkelShB@gmail.com,
	gregkh@linuxfoundation.org,
	rajmohan.mani@intel.com,
	linux-usb@vger.kernel.org,
	Mohammad Rahimi <rahimi.mhmmd@gmail.com>
Subject: [PATCH] thunderbolt: Do not enable TMU on routers that do not support time sync
Date: Mon, 14 Dec 2026 21:22:18 +0800
Message-ID: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>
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

A router that does not support the Time Synchronization Protocol sets
the TSNS bit in its TMU Router Configuration Capability (TMU_RTR_CS_0).
According to chapter 7 of the USB4 specification, the connection
manager shall not enable TMU on the downstream facing port connected to
the upstream facing port of such a router.

The driver never checks this bit, so tb_enable_tmu() always enables TMU
on the link to the router, falling back to bi-directional HiFi mode if
nothing else is possible, and also posts the time to the router.

Fix this by reading TSNS in tmu_mode_init(). If it is set, keep the TMU
mode off and remember that the router does not support time sync in
sw->tmu.supported. tb_switch_tmu_configure() then refuses any mode other
than off, tb_switch_tmu_enable() does nothing, and tb_enable_tmu() skips
the router without warning.

The missing check was found by the author. The fix and this
changelog were written with an AI coding assistant (Claude Code,
Claude Opus 5.5) under the author's direction.

Fixes: cf29b9afb121 ("thunderbolt: Add support for Time Management Unit")
Signed-off-by: Mohammad Rahimi <rahimi.mhmmd@gmail.com>
---
 drivers/thunderbolt/tb.c      |  4 ++++
 drivers/thunderbolt/tb.h      |  2 ++
 drivers/thunderbolt/tb_regs.h |  1 +
 drivers/thunderbolt/tmu.c     | 42 +++++++++++++++++++++++++++++++----
 4 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 57c11ba13459..d10c0d4a9638 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -321,6 +321,10 @@ static int tb_enable_tmu(struct tb_switch *sw)
 {
 	int ret;
 
+	/* Keep TMU off if the router does not support time sync */
+	if (!sw->tmu.supported)
+		return 0;
+
 	/*
 	 * If both routers at the end of the link are v2 we simply
 	 * enable the enhanced uni-directional mode. That covers all
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 8ed373e94b65..648b3d5ca7ca 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -96,6 +96,7 @@ enum tb_switch_tmu_mode {
 /**
  * struct tb_switch_tmu - Structure holding router TMU configuration
  * @cap: Offset to the TMU capability (%0 if not found)
+ * @supported: Does the switch support the Time Synchronization Protocol
  * @has_ucap: Does the switch support uni-directional mode
  * @mode: TMU mode related to the upstream router. Reflects the HW
  *	  setting. Don't care for host router.
@@ -104,6 +105,7 @@ enum tb_switch_tmu_mode {
  */
 struct tb_switch_tmu {
 	int cap;
+	bool supported;
 	bool has_ucap;
 	enum tb_switch_tmu_mode mode;
 	enum tb_switch_tmu_mode mode_request;
diff --git a/drivers/thunderbolt/tb_regs.h b/drivers/thunderbolt/tb_regs.h
index 92d893634d2b..300f585c4d7c 100644
--- a/drivers/thunderbolt/tb_regs.h
+++ b/drivers/thunderbolt/tb_regs.h
@@ -245,6 +245,7 @@ enum usb4_switch_op {
 #define TMU_RTR_CS_0				0x00
 #define TMU_RTR_CS_0_FREQ_WIND_MASK		GENMASK(26, 16)
 #define TMU_RTR_CS_0_TD				BIT(27)
+#define TMU_RTR_CS_0_TSNS			BIT(29)
 #define TMU_RTR_CS_0_UCAP			BIT(30)
 #define TMU_RTR_CS_1				0x01
 #define TMU_RTR_CS_1_LOCAL_TIME_NS_MASK		GENMASK(31, 16)
diff --git a/drivers/thunderbolt/tmu.c b/drivers/thunderbolt/tmu.c
index cf779874c675..33d462b2d905 100644
--- a/drivers/thunderbolt/tmu.c
+++ b/drivers/thunderbolt/tmu.c
@@ -119,6 +119,19 @@ static int tb_switch_set_tmu_mode_params(struct tb_switch *sw,
 	return ret;
 }
 
+static bool tb_switch_tmu_is_supported(struct tb_switch *sw)
+{
+	int ret;
+	u32 val;
+
+	ret = tb_sw_read(sw, &val, TB_CFG_SWITCH,
+			 sw->tmu.cap + TMU_RTR_CS_0, 1);
+	if (ret)
+		return false;
+
+	return !(val & TMU_RTR_CS_0_TSNS);
+}
+
 static bool tb_switch_tmu_ucap_is_supported(struct tb_switch *sw)
 {
 	int ret;
@@ -359,6 +372,23 @@ static int tmu_mode_init(struct tb_switch *sw)
 	bool enhanced, ucap;
 	int ret, rate;
 
+	/* Off by default */
+	sw->tmu.mode = TB_SWITCH_TMU_MODE_OFF;
+
+	sw->tmu.supported = tb_switch_tmu_is_supported(sw);
+	if (!sw->tmu.supported) {
+		/*
+		 * The USB4 spec does not allow enabling TMU on the
+		 * downstream facing port connected to the upstream
+		 * facing port of a router that does not support the
+		 * Time Synchronization Protocol so keep it off.
+		 */
+		sw->tmu.has_ucap = false;
+		sw->tmu.mode_request = TB_SWITCH_TMU_MODE_OFF;
+		tb_sw_dbg(sw, "TMU: time synchronization not supported\n");
+		return 0;
+	}
+
 	ucap = tb_switch_tmu_ucap_is_supported(sw);
 	if (ucap)
 		tb_sw_dbg(sw, "TMU: supports uni-directional mode\n");
@@ -371,9 +401,6 @@ static int tmu_mode_init(struct tb_switch *sw)
 		return ret;
 	rate = ret;
 
-	/* Off by default */
-	sw->tmu.mode = TB_SWITCH_TMU_MODE_OFF;
-
 	if (tb_route(sw)) {
 		struct tb_port *up = tb_upstream_port(sw);
 
@@ -943,7 +970,8 @@ static int tb_switch_tmu_change_mode(struct tb_switch *sw)
  *
  * Enables TMU of a router to be in uni-directional Normal/HiFi or
  * bi-directional HiFi mode. Calling tb_switch_tmu_configure() is
- * required before calling this function.
+ * required before calling this function. Does nothing if the router
+ * does not support the Time Synchronization Protocol.
  *
  * Return: %0 on success, negative errno otherwise.
  */
@@ -951,6 +979,9 @@ int tb_switch_tmu_enable(struct tb_switch *sw)
 {
 	int ret;
 
+	if (!sw->tmu.supported)
+		return 0;
+
 	if (tb_switch_tmu_is_enabled(sw))
 		return 0;
 
@@ -1033,6 +1064,9 @@ int tb_switch_tmu_enable(struct tb_switch *sw)
  */
 int tb_switch_tmu_configure(struct tb_switch *sw, enum tb_switch_tmu_mode mode)
 {
+	if (mode != TB_SWITCH_TMU_MODE_OFF && !sw->tmu.supported)
+		return -EOPNOTSUPP;
+
 	switch (mode) {
 	case TB_SWITCH_TMU_MODE_OFF:
 		break;
-- 
2.47.3

