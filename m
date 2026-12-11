Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006007;
	b=uIVOF5sijdi8ErPomXn3O8dfgj6orXzlnuztddxqoF4ipMZbo5QF0PAFp9Xx/Kwi+LPt
	 OmpYhCZqk1GW00Xb2+22QeB3GMCzN6D1cl4K2fDfCn5i62LBssnvPCuCHeMWJjG8kbdBO
	 gYvy61fmcLRoQ2jJuPKJArnGsmQVPMwbzZn6shCaJ6r+7Gxzao6L/VAtyw3+JZZFznQpM
	 F2bbB1nzkmONW/gbQKKTml6Gx1OzRvo9K0tGvv4q3uh7IJ53Tt+Tl3xfa5s9+AJIZm+HC
	 sHM/dux39pLJQWnIFDACEB8IcluiyS32XJQ5ZYQ+tdDtvD2uGHEYo9+G7lVhxBQRkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
	b=xZ9R5qIYmUgXF85s+7wKI8oHJiKkPg+znxqzYEaWRIPWDFkGScQXLvqkv3DXLooyUlz7
	 7T8KTXzkgHWdnICCIOY2gwS1rvK3UsDYMSvmgAKhqzRfXSChmPQYTLON0XtZQIRcsUTXX
	 Lkfl5OL0rWgJHEdxwoBow4AUgLQSkFG9JV7i0oDN4eHW45oQZ9RqJWNtUJIcylhUwzO69
	 mpDipJqN/26BrLBHP0V520qEEhJfuTaQBNR4Jkcw91qKTu2mIIJXEMkwmXS/FQvZokxKU
	 TMD4ETnpl/gXPw280iduiTXRDcQ9wi3g3sb0JmHn9YE53iYOtiaEQ+WvlVb5j0B85TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mlrp/R1O";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACB8606A32E
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlrp/R1O
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so659068f8f.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006004; x=1797610804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=Mlrp/R1OfT22+FjabU5pldVMq1HAxQCXk3lEtp79qgaZ8vO9SViHJEG3cXQ4nNLGDl
         I4aoueeaswUG9OeUbKtnhP4JCKt6oxzXmqaMBY6G+8zWAymkWuIAS72wYPqY5FCrJcx8
         2OgYWlYXzvUOCwQ4UQ8gLzSayoD1gMh3PRfnbjMkPJI9LAhKWKbBG+ju8svVvwc0jC3u
         hDlUBIbqDCmLoxkSCf8ilxFvbnbmX8Fr0njkbVpDg7bFW3f+eIzBqKfhcoTETMucT1mO
         zD6Td41Otz9iogkEF+0tucpbdQFP86iWY4sPGekD6+wZy6o6Mba4Q97hh876do3HHWLq
         tqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006004; x=1797610804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=RvFjLnZq5Ktff8x7O6+rFM/0cVaiHcqpLPqN4TSPciZ0bssp+pMis+Y496PdgbZWPX
         6Yv0DyXStN9NZrRNfX0gLXMDZRRRk1qPKUeJjqonzdsCpO4fiEpMGM6tApfZnG0KtscB
         nNXwEnG0hhggSI6kFsIC6zy6qjOskBJfCscKLUgRI95LLePkCbqNH3Yp1UT+7sqZFH4e
         qBUZYYng951LVdkFW5fvcTOczLdaz3jCvPUpYNTCKXlspzd3zGnRvYloLOSKovtkr4Y3
         eesvV1gNQuekbU4LVQo4N136RjKAD2U2wkkqH19YZq6qf9/18sb4PcZhDI6Vmto8I7CN
         UDtQ==
X-Forwarded-Encrypted: i=1; AL+hErFfWxMFa74xxlPEIkyqeQW7qcFu8KUYXXajr0TNputXT3q4xvwPuIyI0cr6KSd4aawY3kNfdDzBqtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRAaMS+BaqClNZ/yHpU1L6OoZYYSDG6miP/s73V+Nlo6u+Hdxx
	wHml+pI/xvik8XnF7ecN6NSqhGbiroLTswWZ3zKPetdv3abfz82xEwDc
X-Gm-Gg: AZFdTZfX+i6P+rtl3BpXH9YscrhW00EKShiOyRiFpLCESxAznqTE7R9OBHnNDdNYAKp
	53/UAhK56/Gt4Wj0Xdz6KoRNiT47Ir2g03Qm8MkBJWGrEG8DsaFNVx0NxFE4wUScNG10nWtyKLB
	D2h4BCoSjTiugdicEm85ar7n+Mqn59zYnMQJp0pLK6ySKEwCt4Y0WcHYJFla5Msgww7mYEgfFDw
	h+gmSkWhWVuuCfaKcRoywYhh/DLPKt3qmm5iGG/O0HX1nQmqYfjyBZ6tBUYU/3dF7SGq/5IqmyL
	T8a2KNz8/PBiCzriJPPr2jiTWFMi8pCQkrIPJYj8DTWxSWcDvEBiy2Br5poD5VghKIQ8pA+cD+7
	vSirDvpt5Amj+bAIilFANsY1rd8Mkzq1/phK5IAPHlgbax/jZJi6Z1mCbnQyw3vfxn6l95cn8pF
	XXcRlitcUyb5Vn4tkDuGOYDVZcFqE6/gsyteCcXwTHYqb+hVpTpMwSMjzSbCmMiJeWqRej2h5NT
	xwavax9B3MQ2h62HqF+vdsEAfnrgZqsn/JAf26mxG/SBsiBS9qCgESDz1qrLgou5oh9ZdJdtFJQ
	rD5tkPA2bKfVFJFvTnXMU1dHX5N1OhBkQrXSgu3bzvTkFK1RR6PqaJ4D5qfDf0nGznJFXU+1Xw=
	=
X-Received: by 2002:a5d:5955:0:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4e33f502058mr4044701f8f.28.1797006004323;
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b90sm6388213f8f.1.2026.12.11.08.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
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
Subject: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Fri, 11 Dec 2026 18:16:08 +0200
Message-ID: <20261211161608.1773-8-tvlad744@gmail.com>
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

Most notifications of the battery manager report battery status, which
is not worth a wakeup. Changes of the USB and wireless charger, like
plugging one in, can be.

Make the device wakeup capable, with a filter for the charger
notifications. Leave wakeup disabled by default, it is up to user space
through power/wakeup.

Do not do this for the SC8280XP and X1E80100 variants, as their
firmware sends no notification when a charger changes.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..146cbdd88280 100644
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
 
+	if (battmgr->variant != QCOM_BATTMGR_SC8280XP &&
+	    battmgr->variant != QCOM_BATTMGR_X1E80100) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

