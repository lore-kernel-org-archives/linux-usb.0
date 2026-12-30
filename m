Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627827;
	b=MfCiXwr2OivXEsoRK4hYb3CkB8JZF0S404xRwokij/DcWF9E1Mi5rsL02WekW7QymOQL
	 Qt+qVSsulsJK1a3aJX/xYAHBSi7+rVzde0I2jJG8uLegycShwU4v9XzsyxITocwm9tQbN
	 7lEfTBqvV0BB2j/of+Nb/axsVuThbhlfqrHknz4cn6u1vK2d2yJ+6pIEX+kTrGP3yJGQu
	 TfzZ5c+z0pErH+Yg3h5AIgPTAr7/JgJ2sr3tft8y+sFIy++3lsSZ6N1Fzp3P0EyK6LOWA
	 +TdkYfrEUv+JRN0Kx4eBr2sAivspKvJDbw7tn1YvDE7iYHebmhxznAlXvqJmTElzr2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=immCZRF7qt6ax1s9GahUunEDn3TNG/lmHkzOsF11Pwg=;
	b=250gXuJLbdBtWRfigQJ3/3N2BjgKgWqSWgigadBoyddnoctS0/4LTMLDzgq0rlZ1v2RT
	 d7jDbPZQbGLNItHqU6v4zwPxlBMI5/jVNLsAIMIXdE6O+OBDX3D//kHFLClTyrlfTLRpm
	 RQWzCtSTWlA74Sb6bNyUIfxE6BAvqdmVWFUJ+KEd9AhoaPMACllzcjM4GZiZSabvGxJLx
	 7Qw2UIRv0XaA6k49IPtsJYM+MQWnFhYkL4p30a26oH7S+f6uaY/7O3GuGOgFsQvdr72aO
	 cm+4+tUN91IVTFV1yBbVKVye4JW36X69oEPSUVmx75zEwksNWef90RWzNOX5hrW3Ddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhqZHMBE;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21945606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21945606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhqZHMBE
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so8443248a12.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627825; x=1799232625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=immCZRF7qt6ax1s9GahUunEDn3TNG/lmHkzOsF11Pwg=;
        b=KhqZHMBEsni9JpjJ1AznMAxNiYqi+dK6N//jfPjkaprZwH1awp6FB2H7K5FFiuVQ6i
         wRspOkQl2WNSo2qqVn4aSn/MBgx6Tv+Qq3XPEoYxXJYZ7t8H0cMqcGUvm9mKD6i31JME
         sPJvyuV1qBbbTiQQqjvI1erejwaiMy2iDn+CiAEbnmxkplPfVv1zE46bfUkYaH0XKrhv
         GHKl+NoaEK3+03G13MoTlelYuogoBQe9czmYYlfayjLAkeDDwwnQr1HXt2oBkLfQDMza
         gyzXn8vFrdNUqGQpk44Zo5JNzAXEMQeP/2/P4l0xYIsfnZmVxJt1ywHV0DB84o7Ljh58
         QEoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627825; x=1799232625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=immCZRF7qt6ax1s9GahUunEDn3TNG/lmHkzOsF11Pwg=;
        b=15ft6oCOX5lV3GcBzQpD48jBKXV4UbqR9g3EVAhajXG4/I54NAzwUMTy+xOc1hHGGq
         sz6+BpAtPZBUT97Vt1e/fjiMLr6zpwzkWsNRf1yJM4T+1MnmeSZ5izoSvl//zjn8gZW/
         iQPlLbG63MSnAWrvCnHxhjQyN7WRr5OhlKbthwQatJBJtVaCJjh2xkG1UOQctUvqFAMi
         J3IJBsuIIU/0K9XI1/yAxNF+TEgWdt+TVfrqGdzLMCaUnreunOPiMikt+luqqjyRRJtR
         awwbdQfwtu4pG0Bj9YYPs4NV85ra8Dw4S7MNQgIX4ARIdWLUl31Yz45P0r3ieaRyqeLY
         ur2A==
X-Forwarded-Encrypted: i=1; AL+hErFhXGZJKUUaN+N7J7QvALwi/geRcDrUH/Zk2lE3gj3Q7t0Sx4NYjri9Wn4NT24YCNLCJUJNXmaNET0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOpmPX/yYGEil0BOKHZgvz3Ij9Okf9sml6iwsBTTXloldi8NDg
	fKkhfNm+I8CSNsrLSoJwLmYGdcqeLyz+wkQgtCcu2MF/u+Wgau8RYTbD
X-Gm-Gg: AZFdTZcbmlLHGonO13zYX/U8xTTQPQc9DPER3DWC4yptknLJpvfK2ykOtAepD2AC9Uz
	C6DfMH9xY9buj8efKou3DGNIJDaGKqfx7cWn7ZhXDa6Nv/Yr17cBCmWLscvtqWi3h+4vzfUrkNQ
	GuRY4+uwiIWPzbBFthn9WJT8/cSSRq2Q0lNdPXxi2C7I8RTy0Ecv4g9OwcJ149b89e4FsxtFe9a
	vlk0ErKIRO5khepVlMO16xh8fIrk3FeAtBzYs9HLpNaUZm7narRCFTTMmk9GA3brjSH2mhi0eGf
	0u8yw7U0ESm7i5l41+FyDBrcusOTBSuCiXtohnShJxlbCS/Lp8mqpQ5Y1gTbvsvG6FLkvnogTm+
	u6EZV7EHAIwH3urY1KV92uvBk+Lqk4W2mi+XVxdQQVGTMaMdXES8fyKYu/Z3u7ULS/OjZKxLCp2
	xBn02e2EJ10kLk4o+RqpQTVLBIMfWbDsIGQcFkN6pqnVBnh3GrxglldmUG/RXFkXMoUg/p/EJUy
	rpfThx1I66MmEfH2JzGxecclEsywTji3O/fWS/UIcVFQStQsduWq2jENCiEqFnE36hrVEVnMVEq
	QQ/ZALA/luMeI17VC5i7Rlv98naak9nm8/LSk2v+Rz/aHgPk4P/XMEOVpzmmiG58sblDBzGQeWF
	BeQVIew==
X-Received: by 2002:a05:6402:2b88:b0:6d4:6572:4ef with SMTP id 4fb4d7f45d1cf-6d93bc898f8mr6818162a12.42.1798627825489;
        Wed, 30 Dec 2026 02:50:25 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm7161661a12.10.2026.12.30.02.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:25 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 5/6] usb: typec: qcom-pmic-typec: start the PD PHY before the port
Date: Wed, 30 Dec 2026 15:49:59 +0500
Message-ID: <20261230120000.62001-6-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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

probe() enables the port interrupts before it starts the PD PHY. The
interrupt handler calls tcpm_cc_change() or tcpm_vbus_change(). If probe
stalls after enabling those interrupts, the TCPM worker can finish
attachment and call set_pd_rx(true) before pdphy_start() resets the PHY.

Start the PHY before enabling the port interrupts. Stop them in the
reverse order.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..4aa5869 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -98,24 +98,25 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		goto fwnode_remove;
 	}
 
-	ret = tcpm->port_start(tcpm, tcpm->tcpm_port);
+	/* TCPM can enable RX as soon as the port reports a CC change. */
+	ret = tcpm->pdphy_start(tcpm, tcpm->tcpm_port);
 	if (ret)
 		goto port_unregister;
 
-	ret = tcpm->pdphy_start(tcpm, tcpm->tcpm_port);
+	ret = tcpm->port_start(tcpm, tcpm->tcpm_port);
 	if (ret)
-		goto port_stop;
+		goto pdphy_stop;
 
 	ret = devm_drm_dp_hpd_bridge_add(tcpm->dev, bridge_dev);
 	if (ret)
-		goto pdphy_stop;
+		goto port_stop;
 
 	return 0;
 
-pdphy_stop:
-	tcpm->pdphy_stop(tcpm);
 port_stop:
 	tcpm->port_stop(tcpm);
+pdphy_stop:
+	tcpm->pdphy_stop(tcpm);
 port_unregister:
 	tcpm_unregister_port(tcpm->tcpm_port);
 fwnode_remove:
@@ -128,8 +129,8 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
 
-	tcpm->pdphy_stop(tcpm);
 	tcpm->port_stop(tcpm);
+	tcpm->pdphy_stop(tcpm);
 	tcpm_unregister_port(tcpm->tcpm_port);
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
-- 
2.50.1
