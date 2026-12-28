Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447410;
	b=ZCtLqj1EYiy5yHFPjBuWcb4s+xdWIdP0agXyX38WeGRp4su4EsDr2UMRjvk3epSUrqD2
	 +BFbBEtB5herpogs3fiA21VpOS3bt1xNg5yPeRVqIYw+RBspQpYSmY8TW5AbZPgWqNUmT
	 IB/4iYfe6nr3tQJpdoQpKNt0m6aenKcotfSXXUlKETxIyvwL9c/H/E92K55sesLSwMNlL
	 IwfpS2c1WHG/mX8OOwClJ06chk4qxR8+DbBgXdye+QVRcKzyOdfwBxnCpxEWpimQbSwlg
	 JWb3AmuHSgmaLK6anMfXS5g86sGGfs1+inoUAcS+QBp+SB2vNM9HlH/FQ4oiqt0mh4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KSE8gxQI/n+YsXk3QpD2TNybHHFUxiAuDF8g5eCqN1Q=;
	b=sXoFN5R4xzOSlOSbIwk9CBrvZsNBRwxgG33jAh99mP5B3ewfpN6YSYWzLE8XVKTIG7Ed
	 c3UDnhTovM5K43eIKYnZWtQ9gutHUB1zROtM5phQqx2KK5Qruzsuvi/xD8ZJ6cr3d5aOn
	 RpdgZZNDtkcKSlTzOr8zaQ8M25LN2Hk8EKOTwInPR8nb4mLAjPNhuw3hmQUU0GRa4jeGM
	 8UcESIPIgY4w6q1h0aysEhqBO3moupMnXynpbJCF6oibq4CPHrPhvz1aa/KzdN9juWXnE
	 fAjQzLykDaEybH3G8/2/XpiBlaw/gAX2pc7lTFW0pGPK37Tuh/S3ct7KJdxRmDnX1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DW+4Y2pQ;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F376C606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F376C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DW+4Y2pQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so224742a12.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447408; x=1799052208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSE8gxQI/n+YsXk3QpD2TNybHHFUxiAuDF8g5eCqN1Q=;
        b=DW+4Y2pQNri3Z22wBnAikclCiWsVE+//u6/+bvok2rYoy3l3VWW4YwXuuXvGIXjbB7
         wtYyoO0r/9X2WEdM8ClSPbo+5WUUu7Dsjg5PIqU9nj6pBEVA+yTbWmiRW3EDt7OG/eTk
         r5r/Rvx3X3MKGRQbJllAn4aSc94U1Muiya7NE7ghCG2avulyx6e0HIyEUFjuic2ilDIF
         Zc1Zt8tVPgfV+Eb6YYntQQKCyOT6IBUkRzp75Fr9MGhECQsQmr2W5H72qH4FkXNdT7kV
         h7UQWYsv4TTSmab5s06h5reDJIRI4QCLxbRTkVYSjHRyWvB7chM44Urnhfg4h//RBWvh
         Ub5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447408; x=1799052208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSE8gxQI/n+YsXk3QpD2TNybHHFUxiAuDF8g5eCqN1Q=;
        b=aANjYJjwng6lBsn43I6uZaQC6ChUzhEcpmYWnZZe8cnO09lbxqJZaJFvFmOAaLX2Of
         +7/v5gyUsKGEfX7KfWR4+QgLXNwFoWDOn9qngstQk7KOLz0LQEQaLRdWUh1fQo9pzLKn
         5mjwjRsc9QxEoKwsHHtWrWW4xcZizR8GUxoC5CHJ4PhIcPTBeaM5yBZ1xSG86yb5B53A
         C20hY396n4Y6bum6E8wL8j1pmbWQFIdMzFYQzfcIjFfZEmYzzaYCQ7VPSJqJoblOYC01
         z73I33Rn5xDkt6cT4LYLFndCPOg0+JRSVS37IgB4dsUU0KOM8cpidXd52yF7OZOaw9aQ
         nPCA==
X-Forwarded-Encrypted: i=1; AL+hErGz/aA3+3CAIx8Td6vMdL3/wLHEZB4h+2NR94l/6S4Wvy/V4k3m/18zsIHXO+tD2csTYEorxX95SXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeGRQ239nZleJEOgmEnATvoeWHcY8PbmnGh6OIeknCh3ZueiP9
	OqPDPo8SwX2KuqCmPTtSFYAKkfhySgXBaDSiT5+xN1vhBWVPlVwS+icG
X-Gm-Gg: AZFdTZeLiWAdBOeBZ7yu/EQ+WzDseWXIkvludWhx3yafWMlWy9PUrtAMlkYo5X3PNTg
	23PUSlWnhiRV9rQazhTtxgIBRAN6McTPRpc1tdlEtzHwnsjgmIt1ElkHv7kRX8bJqhZrGHidxom
	nMGRr2CAL0bNSf+XR56lFwQr45m/UQ7MSRlxU7ijmT2AHGseyjl5wXAWEGZFqWhHfoJi7QhLyH3
	KOtB3/HdrJa/kPJgd8sQ7lsMfrVvmhiHqsfmxO5nD7LxuTxc3hAn+r2g1QowNaKzqRRCpbYEJIp
	NZWALVQYa8eApzeD6psRG0ZfXvIRgZm1xzEnYync8VueF6B/HV7V1xKZuHDYVCpUDS31ir8YkjZ
	lfuNyYbKvKMcpGdxoHbUvNhssoayhi4hNOOZPdVqd1q3oUnF7SJCCZ4j/tDcQ62VQEyZzMRzDgZ
	zSWE4BoLb14Nv9APgFU79k7100fxOO96mLw1kHGi7P7H4YNnT7ifJUCizxSVQZlNs3vLXnV/EYP
	Ky67of2iLSVkaVCfzjqHMG80GEV3IN6CG/HPG31YRAPeyH4h3UwwTEna+hWqtVa+J0fg7b87R7e
	qT7g9WOCztC2Rdoc1VMtoyIZYPuG1nhF3ppbwEsgksOoZlettsHOk6ktbIxHnCD2xfeMjilKDHR
	+wA4Ppg==
X-Received: by 2002:a05:6402:1950:b0:6d1:206b:63b3 with SMTP id 4fb4d7f45d1cf-6d2fef25ed4mr10553672a12.14.1798447408325;
        Mon, 28 Dec 2026 00:43:28 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a59f87ed8sm91674166b.32.2026.12.28.00.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:27 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v3 1/2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Mon, 28 Dec 2026 13:43:17 +0500
Message-ID: <20261228084245.30213-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
hub. Before CC debounce completes, the PM8150B can report zero in
SNK_STATUS, which the driver interprets as default Rp.

CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
check the PMIC's attach state and report open only if it indicates a
disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3..ea2376e 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	if (!attached)
 		goto done;
 
+	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
+		/* CC_ATTACHED can still be set after unplug. */
+		ret = regmap_read(pmic_typec_port->regmap,
+				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
+				  &val);
+		if (ret)
+			return ret;
+		if (val & TYPEC_ATTACH_DETACH_STATE)
+			return -EBUSY;
+
+		goto done;
+	}
+
 	if (misc & SNK_SRC_MODE) {
 		ret = regmap_read(pmic_typec_port->regmap,
 				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,
