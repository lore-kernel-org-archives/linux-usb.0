Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290516;
	b=3Z+8oEkAN3ZlVi4HwnUw6Rka0ZRwLph+vDOfIuCnwORFv3hQ6qTXqvEUTPCfOOLulIdb
	 XGmxaEAt88M3qH4nSHe5cOFCvvNmOz3bPP89f9/EbUdXcjRwxbTHCiPpyqDpcSmmWlxSa
	 R37fH/+88dHJibyBwfjiDJltKSQkEPkvtgbWkh2MtLKBj19kGVl2tSjB2bLB9ANN9BorS
	 eEyS0EWAEAgawvpsFUKD2R0947LeCL97BkfIZJ+KDjxeIS8Ab6tjH8ME9lM9kgRvoTwtF
	 kJVkvYkTzvh2nVGZGe+JfptsLx5lPmAyleBjtSu4nWIY3MXjQcI2gUYFD54hn6DpGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
	b=yFGSJJUpgHjr1rWxVnzcqk2U/T2+xm6GeayagUfPIklL529x2jjttPE/ksQte6bywtuC
	 7uzs9158GbTTyXGnibVpV+7repnwCunKoKxnUTLzjlSCo27s1QxfhQg0rThSlwM14JGXw
	 sY0hC3fM/B11DumR4A+NHI4dF5jZjdJXM+1NW5FHxjzIajhrs3GrQrY9R7F6gqiRG4Abk
	 PyPM/ExSY9c988YYhA5lSsbsce5DqFLCy1OKyjG74vCm2PWfFLNfCzXkgsGdVXhF8rBP7
	 tPLGcmzwIVXsN+URlCvFKswMHrn0+0T8bLlPIcweeVOmolIwXs+/oBZcuGrp8aIT7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S7jLEfJT;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539EE606A320
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539EE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S7jLEfJT
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56073bddeb9so46499271cf.0
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 05:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290515; x=1798895315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
        b=S7jLEfJTaLZW79zwSGRSYtMYQ/UpRcf1hoppU6ySjzQ7R5UKYMQzZrnq30XWZZsZ6D
         I/ydWPJJoEV7r2s0tDQG6LeFXkCYxdmuNHBC0ZoRBAftlJzSqx1wGItPYG2JByy6+9FI
         p2gMtmqCINFD+Y/wJukJC649IEsvbFvQ3Oi5hhckEdkcc9JNqC6Vmmg4rzQdlfiU7OKr
         5nY2ktwTk3Jd4uF/+kPbtkyWaBF1LtbfZ2g0fggp/iWnQ35MkiGXCAuRR4UaG2dIYTZJ
         /YuD7IStfmYKdtUxHgLiXdiwoxB7fWF3ZKqVNNTUQg5qk3ZyEmIBJIe28B7A+Xje4Lzw
         RARQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290515; x=1798895315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SglgWk4RQaRERRJ9Svn7g/RO7CRFaKM92KpDdVGOE80=;
        b=HtcFYAoVFj/SN5uqIaqlK4J3iRdVFyAXrBoLdwivLv1kZGmiPv/w8rGejX6Ty8oN/I
         IhDfMXfJ46LZJ2ufRXOaFMi/jw95JtZT7ClqItciy/YPJdY9YCFrWK/n4kC4JiwUJCc/
         yBA1iiUW6uXQO8MxeYbu42MxfrFXGIhEEDMV/RzLWDUxlBly5huuhWqQnug39iUgcP52
         g0QEoFoccHVKCKoFlxKaRfRjt2CGPwV68/5rfF+iqpR2vEKwBBvWGlLbf+iVi3eswYlx
         RoDSuhSwHe0TPArdeNyDB/KjqslUJSweixuI/84ZcVNh8jrTEthYtYCSRBrrcFvX5FZn
         s8jQ==
X-Forwarded-Encrypted: i=1; AL+hErGqu1k9pb2Z8NvNyMcgZt2bygxtgm7TjcgRJ9MFmIHuDsvXe8yj23bD1f4+RjL9Uz4Y+uSMy8iFDQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uER1pHJ3U2J1SngceqtkSkFkq0xXsc4/O3FZs7hq36WA/RP0fqX
	TbGVrUENByJGZIZ+rtWchcpjYjLvD8RKcPA4rFkLuXcgmhiI8dKqY7DW+GE7iN4uOTM=
X-Gm-Gg: AZFdTZfejDXMqKG3Z+jakUm3u3upM8WTpdqp8xaGJLNsCTiLDMxpVddQykrXWDozRSc
	Ps5M+1jaXh+xxo7TWxU1h2UdnMpGfYt2k0jkPUZAnlEg2wsxxy2/gTg7Z4+GRxgXjDIJu3R8jV/
	qMINkOEw2g4v0d9pbFEw0/bfGXPv60HyyOA6ia+UZcd0H18lX1T/Jp8BHQ4L3cKoMZySQUFfNYx
	asx6heoww2YHQMa5xBRVY0wuU2frh37YkQhCAmpxXm9Ug0m/8w3pIcFSffLnfF2iS2TYGcYhAL1
	HO5VcwxI/EFbk5hlgxgzjANbOT9SWnTKA94ou1v7mBAznQsGw0eUeWRUYXFTgLc7PS61s5N9wR3
	UF1ksOEc/Irqt61ZWinIFSk7ify2Qt0UvwQyUMnjOzu4/APkazjgOAdfV2szcHzdqoSoEeUnNHf
	7f9xvx1E6IhjrO6ExNLwfIcBB/29vpbUGEjdEu64dkXF2I9+ftJDBFmR1gWiBlaxIeCSip0O9vK
	mSFTXaX0f23l9x3fqwIjkp6Mf+Bd2H8DHeqseKnRuqJYQtOOnCeTvr9yquRdSdBwFbL5PBiKcwQ
	6lPKezSMZg1RC0RdmA1wH5b09CKo/u3VAWBYSSzzyqij9b4z
X-Received: by 2002:ac8:5fd1:0:b0:560:1f8e:947 with SMTP id d75a77b69052e-5608f4606bemr206491841cf.18.1798290515299;
        Sat, 26 Dec 2026 05:08:35 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm183436771cf.7.2026.12.26.05.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:35 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: mux: ps883x: gate xo_clk in reset and system suspend
Date: Sat, 26 Dec 2026 08:08:27 -0500
Message-ID: <20261226130827.25702-1-lnicoara@thinkoid.org>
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

ps883x_retimer_probe() prepares and enables retimer->xo_clk once and
never disables it until remove(), even after ps883x_reset() powers down
all six regulators when the port is idle or across system suspend. On
Snapdragon X1E80100 platforms this keeps RPMH_RF_CLK3 (rfclka3) and
RPMH_RF_CLK4 (rfclka4) voted active in the RPMh sleep set during
suspend.

In addition, ps883x_retimer_remove() and the post-reset error paths in
ps883x_retimer_probe() call ps883x_disable_vregs() unconditionally even
when retimer->in_reset is already true, triggering unbalanced regulator
disable warnings on unbind.

Track the xo_clk state under retimer->lock, disable xo_clk in
ps883x_reset() and re-enable it in ps883x_configure() when leaving
reset, reuse ps883x_reset() in remove() and probe() teardown, and add
simple system sleep PM callbacks to disable xo_clk across suspend when
a port is connected.

Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 (X1E-80-100) on v7.4-rc5 (rebased onto
next/master after 1f9d65e06cab and 640d4a56958f): rfclka3 (0x45004)
and rfclka4 (0x45104) now boot at 0/0 when idle and flush s:0x0 w:0x0
across both s2idle and deep suspend, and unbind no longer warns on
unbalanced regulator disables. Combined with fixing tcsr syscon
bi_tcxo pinning, fw_devlink sync_state completion, and disabling USB
host wakeups, lid-closed deep-suspend drain dropped from 1.24 W to
0.78 W (-0.46 W combined delta; per-patch share was not isolated
separately).

base-commit: 742bc5bf1c12 (next/master)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/usb/pd.h>
@@ -80,6 +81,7 @@
 
 	enum typec_orientation orientation;
 	bool in_reset;
+	bool clk_enabled;
 	bool disable_usb4;
 };
 
@@ -164,12 +166,40 @@
 	regulator_disable(retimer->vdd33_supply);
 }
 
+static int ps883x_enable_clk(struct ps883x_retimer *retimer)
+{
+	int ret;
+
+	if (retimer->clk_enabled)
+		return 0;
+
+	ret = clk_prepare_enable(retimer->xo_clk);
+	if (ret) {
+		dev_err(&retimer->client->dev, "failed to enable XO: %d\n", ret);
+		return ret;
+	}
+
+	retimer->clk_enabled = true;
+
+	return 0;
+}
+
+static void ps883x_disable_clk(struct ps883x_retimer *retimer)
+{
+	if (!retimer->clk_enabled)
+		return;
+
+	clk_disable_unprepare(retimer->xo_clk);
+	retimer->clk_enabled = false;
+}
+
 static void ps883x_reset(struct ps883x_retimer *retimer)
 {
 	if (retimer->in_reset)
 		return;
 
 	gpiod_set_value(retimer->reset_gpio, 1);
+	ps883x_disable_clk(retimer);
 	ps883x_disable_vregs(retimer);
 	retimer->in_reset = true;
 }
@@ -202,6 +232,12 @@
 		if (ret)
 			return ret;
 
+		ret = ps883x_enable_clk(retimer);
+		if (ret) {
+			ps883x_disable_vregs(retimer);
+			return ret;
+		}
+
 		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
@@ -493,11 +529,9 @@
 	if (ret)
 		goto err_mux_put;
 
-	ret = clk_prepare_enable(retimer->xo_clk);
-	if (ret) {
-		dev_err(dev, "failed to enable XO: %d\n", ret);
+	ret = ps883x_enable_clk(retimer);
+	if (ret)
 		goto err_vregs_disable;
-	}
 
 	/* skip resetting if already configured */
 	if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
@@ -515,7 +549,7 @@
 			dev_err(dev, "failed to read conn_status_0: %d\n", ret);
 			if (ret == -ENXIO)
 				ret = -EIO;
-			goto err_clk_disable;
+			goto err_reset;
 		}
 	}
 
@@ -530,7 +564,7 @@
 	if (IS_ERR(retimer->sw)) {
 		ret = PTR_ERR(retimer->sw);
 		dev_err(dev, "failed to register typec switch: %d\n", ret);
-		goto err_clk_disable;
+		goto err_reset;
 	}
 
 	rtmr_desc.drvdata = retimer;
@@ -549,8 +583,9 @@
 
 err_switch_unregister:
 	typec_switch_unregister(retimer->sw);
-err_clk_disable:
-	clk_disable_unprepare(retimer->xo_clk);
+err_reset:
+	ps883x_reset(retimer);
+	goto err_mux_put;
 err_vregs_disable:
 	gpiod_set_value(retimer->reset_gpio, 1);
 	ps883x_disable_vregs(retimer);
@@ -569,16 +604,37 @@
 	typec_retimer_unregister(retimer->retimer);
 	typec_switch_unregister(retimer->sw);
 
-	gpiod_set_value(retimer->reset_gpio, 1);
-
-	clk_disable_unprepare(retimer->xo_clk);
-
-	ps883x_disable_vregs(retimer);
+	ps883x_reset(retimer);
 
 	typec_mux_put(retimer->typec_mux);
 	typec_switch_put(retimer->typec_switch);
 }
 
+static int ps883x_suspend(struct device *dev)
+{
+	struct ps883x_retimer *retimer = dev_get_drvdata(dev);
+
+	guard(mutex)(&retimer->lock);
+
+	ps883x_disable_clk(retimer);
+
+	return 0;
+}
+
+static int ps883x_resume(struct device *dev)
+{
+	struct ps883x_retimer *retimer = dev_get_drvdata(dev);
+
+	guard(mutex)(&retimer->lock);
+
+	if (!retimer->in_reset)
+		return ps883x_enable_clk(retimer);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(ps883x_pm_ops, ps883x_suspend, ps883x_resume);
+
 static const struct of_device_id ps883x_retimer_of_table[] = {
 	{ .compatible = "parade,ps8830" },
 	{ }
@@ -589,6 +645,7 @@
 	.driver = {
 		.name = "ps883x_retimer",
 		.of_match_table = ps883x_retimer_of_table,
+		.pm = pm_sleep_ptr(&ps883x_pm_ops),
 	},
 	.probe		= ps883x_retimer_probe,
 	.remove		= ps883x_retimer_remove,
-- 
2.56.1
