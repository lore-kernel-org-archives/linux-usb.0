Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960056;
	b=GNiHnpLMt/CniazrhFq6gnAzw/h8Z/+Sj8M0lsK3Hosj7b2M2/5I2PixsfL3csEQprpD
	 7JZXBkHBYllRoa5h0js6RCfTC3jaYU7W0oR1FWiGNOpTVzisYWQFEjYqBaipJtNqSOM02
	 0aJ6unvL4m5YR+bXzeAElBuHz+hlaiNlAAisLfTkKcR9cqtzH46Uavb/sR0rvJMaRrgCp
	 IxQG/PPUkDVjS+3CUXVLVaBuHWPml2dZW4RZ/bTBA8Z8RbF3WgYIbRWQxOMsX7DHaTn8L
	 dJE/KLwxTsvEYA2DKd6va71UMgW/awZhtZRrS/bPX3qCG1MjiWI519dkG956MxQuRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
	b=nfLAcXfAODyM8vfQ+BnBK6lyi/Wo0qPcsGLYlVmIdANXw1+V4GU0GSN64h57t7Pjzn2+
	 TSAH9vB9NsysYZmd8HmfJs/bXe8zUlr1/6CjS4K6sfHWfyqkdMGJe1BJRKHm+HZxKJOzF
	 5eYI4jl3g5wtdEc7AjRJQapBryOG80tVKe3ky1Gi0t2UcURd09/qFBn1oy9jmrb3K+kUS
	 RkAi45G4oj1hcU6dyKMTHRKnA3PytzwLrq+NIE1atd5AG2ED0AsCcsFtGKoh4ffOh2408
	 7o1ygT0gK3NEJQrCcfzlLxLfxrrhBjFhNpstru6SW0i+TNjYxPky7XYsnYSkSXfkzzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EC0606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EC0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so79968635e9.1
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960054; x=1796564854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=ultMkePFvBOmUIO7TIWZZd4LpoWzgaT4Zpx/a7ed7R1em/MmZLAICXSZVeMf/CBaMQ
         hSLSvdAn2OXuMkohQMQBokmNOCzxz6jqxcEHNSFT72NB25k4vd+TkojYVD7bFjuyF9hk
         pM33soUlnXH8mfINK6kTo1AWJ3bDVmPtzhJJPyTQo+Fg1m4zOvxVct7nWYVeY7slUV21
         c4FxIrBHHsMqzBvNVgAorTrswVZoMk9QmDjYvEDvoh8gOKNU/9fRGoeI9lpVvTxcWXF2
         /JCs4xt81khkk10jO+isOIfvqbTSeHCnJoEPeTT/y7vPFefGJUbAvZs6rLcb7KF5t3Sp
         00Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960054; x=1796564854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=07qjFis325dC6Fmia2b3zZtatHMQ+QbQQEo4HutWStK5Ji82+hMkSmT8P6Q3uA6gPd
         w/U8+JaSCaat1TQ2kdtrlqtxjqjvQsnQhyq25GCK3wgGxrTf9ybn/aEq/9c2cytf/rC+
         OOJw6USr4gcKNBGG01lfjP0ItrzeDQuz7G2X36bWXK3a+7hsqGAlfFuFfhwF9wpJl007
         Ds8UFqJIICF6x5KSDz5HpDLDjZrzlpOHM3y/+GkIAZLN8qCtOdvP54y5hsoEAH4CsG9W
         YtDswJ1x3ZOaPxEtW8ZCOUMQyPGiXwSPU5aV1G7kxQB196J6s8UQBvxdwrecThD8zTBg
         WhGg==
X-Forwarded-Encrypted: i=1; AL+hErHtUaQWwCpxbUCnB0th4VFu5rTk5icRz1OlTGYI6VXDLbvk0/ij+rQeCGUQCmkOLuYPWnMdc34BQS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MARTWdz3bEjBSj7ubBADFg/RG1nDv3pI6PCCVNJns0JwJGypY
	65nf71AWYgQFenUmw0bNGJiaosGUniAuLQI81J+Qx0GKOnlggPLc2l22
X-Gm-Gg: AZFdTZe5Ki+3etv618VKTSv4m3805EFMYMS/rDVJX4pjOrUzLbMyrEoDTSyE4CWXaby
	HoFIIJdRK28WOc9kWryiX4nerYTkDISp4hcX5job/08JIdyq0rQLskMS6zn4JC+K+Wf8zBz4NE0
	ijSXYoShFTo713iBWC3juRHcMQBsXivCfu0BYL8MSmJNM1i9izFMd2xm5fZfHBdB19sNaJUXdwH
	iAhyix4zzjyyqQ3N5OyEyVm00WSYQbcdxshT2yxx02jq1JVInOhiXy1c+ez0GpP8Zaxb0pgJ3Sg
	u5itPPGlXwKsRmDLrSN8w5Rcgfi6dICx2IF2UI4zApPpXngsIMRgFbjrwk3js7239eHNMMP36Zj
	bKYJru/QeM+r/9+OG9NcEE+z7BWn2oDlN7wKWC5Q+PiL2PiFwcLtReSfmFDPn8CN2sUv8JZSt4e
	2YFPaR5ejHYjOhX3PvPsSDMtepj9WeyfLJG8cTGQ5W6pJtbqCo/xZDELCK7rcZr/VCDhz6UvaiG
	3FODcTYPGtIcmoK2o7lkyuTxpxOKxy6jyf3RdZwxNKVMmqqa00+0sM8TlJ+/ObdX5/7AQIxYjKm
	EN/AxZcPNgW3gZb3e1lWFGHlqd0M1GkrHt685q2of47v9kyg87vldd/m
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr621864915e9.7.1795960054072;
        Sun, 29 Nov 2026 05:47:34 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1337555215e9.14.2026.11.29.05.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:33 -0800 (PST)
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
Subject: [PATCH v2 5/5] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 29 Nov 2026 15:44:41 +0200
Message-ID: <20261129134442.579-6-tvlad744@gmail.com>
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

Most notifications of the battery manager report battery status, which
is not worth a wakeup. Changes of the USB and wireless charger, like
plugging one in, can be.

Make the device wakeup capable, with a filter for the charger
notifications. Leave wakeup disabled by default, it is up to user space
through power/wakeup.

Do this only for the SM8350 and SM8550 firmware, as the SC8280XP and
X1E80100 firmware sends no notification when a charger changes.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..9902192b2921 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -9,6 +9,7 @@
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/power_supply.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
@@ -1723,6 +1724,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
 	complete(&battmgr->ack);
 }
 
+static bool qcom_battmgr_is_charger_notification(const void *data, size_t len, void *priv)
+{
+	const struct qcom_battmgr_message *msg = data;
+	unsigned int notification;
+
+	if (le32_to_cpu(msg->hdr.opcode) != BATTMGR_NOTIFICATION ||
+	    len != sizeof(msg->hdr) + sizeof(msg->notification))
+		return false;
+
+	notification = le32_to_cpu(msg->notification) & 0xff;
+
+	return notification == NOTIF_USB_PROPERTY || notification == NOTIF_WLS_PROPERTY;
+}
+
 static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1896,6 +1911,13 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	if (ret)
 		return ret;
 
+	if (battmgr->variant == QCOM_BATTMGR_SM8350 ||
+	    battmgr->variant == QCOM_BATTMGR_SM8550) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
