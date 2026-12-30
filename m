Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627811;
	b=Ys5kR7z6jWavAYK8wSRlm6ZJ05t5SGYKtbwVBNxoM5dC7ijd28Pj9UQRhfRPeD6QZLCN
	 dzE0l+oLQOeGax9npw+Y/84Nxtfj22W6KLgTkHKQSxNmx5Hpx+fLCQ/ZBa/NOZQZ6BoOB
	 IVRXIgLNUi14GmZ4AY7Ef7wWR52ZBpYAjDTb3cSOAOzhOP4dYzNgv8A/2jhrifWX5REeR
	 EsIytTPe87l2QYVX/jvvs9R7z4mXrtfknEI1gJzgvz+HUq9J2ZIr1xIwqZietJrSJbW2K
	 tdhruEJ/DTBZ3m0paJ42hTaU5CLhFUbijb5UCr6g7bvvM/9mbH9g9eBkqeqE5mTTjBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQgQERgv5ny7m8sObzk8PLZ0ryxqPyiof6K4CHUSeL4=;
	b=erJAAqdfWegNi+bSowhqHlg1FiKGFuORQHzGdiUz3KvOe0yLDnwFfRfSgVpvPuSsXoCE
	 I7crCJ4QyHOooKjMigx1N58iugP6PBl2tSxjphEIdaaqwInDcnIo3E5iZIbucoxMgZP03
	 uAgb2/I6hbFC7i4b/mi7k1ii/HUrBSOIR+8ShdyGws42uoU7b+7xgOlHLyUmAmak98fc1
	 fKj07bYBymN/544+LXPF9mTkb5tBZN8Ln5bzolCU/68ipiSXH+Pfn8s7EFi3n9QvHT4+8
	 g1UEJsub9GfF1olgAn04euw7FoLnxzRQXJ6D/NIvPCxWDfsBvLt5LnWVn+v9tqfyHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdEZjN0N;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECC9606A686
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECC9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdEZjN0N
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a89895a31so92998266b.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627809; x=1799232609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQgQERgv5ny7m8sObzk8PLZ0ryxqPyiof6K4CHUSeL4=;
        b=LdEZjN0NT8co1ReTXt7fHab51CF/slurAtU+0ktw0xshZ8lWOeV/Dc64Q0YrIUYU2W
         PuB/7kYxN0SCxssH0l4AW/7+o98MYb57UrqSnFytafo/DNgnhNS9V/6FzFtjJkd5BYJ+
         MfIvPTQPZQkQPnFJUT+5U06P9qQLTmVkzuNFLOy3dk7//wBn0KWGLKFFlwKRKXwKWYxi
         HsLIgcpR1rd24HrSKuEpJULFkO60VUjCFn0OJPkPQM05ijRBlilcSXEhRnlWPbgS4Lgd
         EVzGzPXZ6UCwLWak0plz9o9kU5YeITdMNaK4c/5405IljCgv/lkhxiE7IMaPLTBgvtic
         Ndeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627809; x=1799232609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQgQERgv5ny7m8sObzk8PLZ0ryxqPyiof6K4CHUSeL4=;
        b=fjCeW86JrFZyYBkrReOV0p1ypI75eLU8ceT8fRk93bh1U8SXDnWxkVlF1bCm85wSp9
         URJlpbET7hItGT0uGYthpkvtKW5GoCH9+f5pILO7Fybp4se31gW2ih/N5jf0dYpK+FCF
         otXYTCFc/Ue613dwsVRS+DysexVbjPU4hA26txBIFd6PXOEyS/erWz/r73kdGY+JJk78
         pWKkgLcQW9ApZ2EUAC4yyPKkI0dkwkqGpMqyQF5ZbbLPUgxuvEaxbfHJji2CqNGjwh7y
         Hmq6JXIoOnjkC4Yex9bmQcEv9XDl/e5czf1EyjEE3SFCodHVVTjWYev+8WAVBG+xGU9Z
         sjjw==
X-Forwarded-Encrypted: i=1; AL+hErE0Cw0A7uadLvyHxye5gkebjBmjF5aHyVLQqTYEHrVOzstSWOy14A3L68OqNXQG95YpS3u8rI/hBss=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ZXXm2X7YKosh+/gyriCaQjR1rpgQH15FRlFEDncFcieK7n8K
	KBxsoymd6zinPHXmPc6qE2b1rvhIeT0hrnzbiMCW3BMy6yTlymj/pmrL
X-Gm-Gg: AZFdTZez/Tfdj+SU/1FX8CzTkW9f0IKeXx8pSLjoNgpckaZr9UdYRdEVQW16PBIRrHq
	UyfE7AW+D1kj+H2B/1uPYNXe9u6tAnT/tnlWOpgeSa7it7fDErvDBfnK7gv4k7EM1nYtS3OpOX0
	EyXo18cyjeRaXehYfjCyM937Yo98AD1JVR60z+tcbdwZVst0nIBco/TO3Xion6dr9Hl6OuaRzxQ
	aXMmUSRJeoPvc1MFTzZ1UhAnahQwkKIRT4iM4MkDeoGpiyseFRF8T/OhXQA3C+isPiLHt+ZvYp/
	VwvncpSc6rT4oPEkhjlM11elvj+SDdNe+NrKcRPdInHKEXeazVQb2/jmg+x+aBXv1Kq4XWDsC6m
	Yv1CK04I7fn7lmaRMY13H2aZXpbsIm9lDj41DWOeoSufAd47ueW14kKd4N5jK6GgJIFS1tD9xWV
	QG5IfV1aUY6EtEzwtk3GGo86Hkro2YafWIyAGwVKHpnvYi/EFTUwHQiX37L2dDw7yyRUFqZzaJ7
	3mEVzdsfmQhnNsYPMD2LAS1FUtGuyHIEW1z8z8fyJqLOJrHHX1VumdFNxtFjLRzxeueFjd+khdP
	A7Kl/5IJZC/lOY46IRfjAktelrfUkCAVF5NjZLzaAmYkJnFQLWrg3C8V+NoZoGEeR+bXkK8Vth3
	oMz14c0KTqqApJzSmYurnTxny/1k=
X-Received: by 2002:a17:906:c10d:b0:c50:475d:980e with SMTP id a640c23a62f3a-c59ea82e680mr1467033766b.38.1798627808981;
        Wed, 30 Dec 2026 02:50:08 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f6e3sm977773866b.8.2026.12.30.02.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:08 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 1/6] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Wed, 30 Dec 2026 15:49:55 +0500
Message-ID: <20261230120000.62001-2-vladislav.poplavskiy2004@gmail.com>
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
-- 
2.50.1
