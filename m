Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539339;
	b=UHrFe5DHtyEO3/hZAhsf1bP+SRg2AF/ycw53bnNQaeWkWdd9u53AyigsvX6ylyVTZ4Is
	 iKhXxLqqB/i2W/u54sni2mz/JZe1ZEPndAm146D1BIJEAD0X3l/TdoWvVFhEZbIFKGYo/
	 M8+ge32g5x/yYRDlWG73cbVqKD9NE+57WF9sFUcwSup1j7wl8hoc9fPXy6R4xYSF/Mc5a
	 Emt7hRp31wFq9OBR25Q0SDtwR7JN763GLD8uMRlLZmlyJE2NivgkRdE8k98iLJElYqEUy
	 FosDmwIMiHBd9eXoMVkT7TRfrihFO3iXJf4yahiABaX7AjbdXyyrrK1hTXGb/2wMQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
	b=xkLvyuSG0c0WEC2LRG7DjEPb7ZUH/guMDFs/V0S751sA41ITY7ZNyDKROi2GvSSX9TZg
	 rMtbUfr+OFy+qPuChQ56dtIhlxvA6x3mpPfwNpjmpTB9wHYa6R2JwmnUpGmd4dOQaZ71W
	 FmR/XjbJ0rINzScyPGXlL5VDdQEiuwQkGvN1y5Xah40wvECF/OTKO2/FlfCTy7/hJeaqB
	 oy7xWA9lQQd6Si56yWidfRb+qz2pIisU6AMxyiuQXPetSjhqo/vk66p3aHpDSoVcdCVAz
	 eH2hHuNWGhVshCwlwpAtpymQdQXUwSO2XPQ77zeN/Eo6CAq4irmnaI7TqpZh2UgioiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OSNCkChK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC1iazJ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5B7606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5B7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OSNCkChK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC1iazJ+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kReh3266730
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=; b=OSNCkChKMc6F/SeU
	1SPV+hcA6OzoHfMWAQta2sk+mWznoxcPicvS/zrBVm7bOEmfemQVQi4sdHJKID8S
	E2QOmaPQyJgwIgE0VKW4HupZhbdr013xkLs0TgWXyaCZquCukYtjR/4y1f/FeZpF
	TwIUZEvxDIZPkTceodmUy3egVSKiXRztSqQuP/s2tiqUddne8LOzWMO2nHaJoY6z
	2gAdxX1ruv+A2tqEJ58JniODc6fwoXn2QY2Rqy62UOj5JBk0Hp9m/DM0DaCN71i1
	H4YZ8gujiI86avHxjbnb5fdoxCmkzGiBYpy6JFJetfh0+g1jYn0tZQcF8K4CdjxL
	CRhSag==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8ec7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:15:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so88939985ad.2
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539337; x=1799144137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
        b=HC1iazJ+lN2BrcDXsKHLvhvqMp0yPKByHOHb3rLYEyFh4mngj6Yy8jruGam9CR3GzS
         YyWzwC75kzoTbn4oQxW7gRAc1dAUJZKUENVhCYxtpfIfQqTR6nDRZtWoS4v5tF33eG54
         Vq+7zN9pzIwRW+yvDoadL5x2S+pNUBbToKckAauG2N4wem2pYWp3y0Kh6xpyHsoNgNzk
         0U6tFJWZRk+eATO6sL+yyETmFYzq7QMLVvmN/BFJ5APt14A8gSBX3o298B9Vr6W4Vn/W
         aMkNMe528AbPOQTuvhJ0oFSoGqBL/QFxKsfSOGXYAnJz8vMMzXxD3v0Ae4iYYcyqku0N
         fESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539337; x=1799144137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
        b=P0o2wADILcCai2uj6oXceNtOl3u2k9+LbPVV6fJuddoLP8tIT/pkjxa7AMAKpzjDgV
         W7/WMbQ5+PiBK5iBOqG0+s2fYDnf7vdomlQu+rFGQWsvG4sKwllscWi6Islur1+2h5Nb
         CbZuW7+gq/pNqwS/M0hYAJrAxpOxYFN9H+KSL7SzzRYpSMPTOqzgaZdB+OZbTDNlqWc6
         y3YXw5sH05i2tVhoTSoiAncQhSf3SUHTcpwwQz/DnWu0oRB5AUB0lqcflzAiUrD63ZRX
         8+dGVFgvOZ16P6JCTH9MHXtKfQ7sPAEWLEaaqMApVdEBDmMu0jr6pzyzUl+jnZYwlZRb
         Fk5A==
X-Forwarded-Encrypted: i=1; AL+hErHGUvBcjjyYbxYqTtGBveHo9ulaB4ntsc2sxw4eeclJnsAcaNUJcvobQiiKxhxZWi0IpdgkeN65QQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+OALunNchOYGvW6gAQZSAYFcGuBVua3yIXqFFSC7/RqgkXeHL
	RQvL7toCVzDg0K0CwEZMtStWt043g0WtwRPxkW8ESHmWQW7dbY5mvbETHVXX5gHq6sXyo9zy3Pz
	e9o04LrXnAFGm/Li5TRhXoEI6jxYquhFqyK2m3K7eVs8lrdMsVzGaiZuthrPxNQ==
X-Gm-Gg: AZFdTZeXld9DEGm9rcq2N9H/TluqqArjMERLuTCulPOBoJHGsE5sGQfrb8tMq56T051
	VqsAlswFe+wXXENATobUsGqg/Dgg+BbajAAwcYCMRviRy1D/LE+CcwKPtEyqxm9p3vyc77+HMS6
	7H8FGkbzhe8nj0qZUnYcCDdhFaCslFQWL1RxX7NoqMfze+4XXbE+CglK6j1rDid1GiXbtn8pb4s
	58NJMUbn6C7L7xGRkBvHu/OzkNEjE4NGyIKicHtQW8J8zLnVbhm4FVN6QnaD75QmPM7my1+n6kb
	xr1SoqXsPH6G3pUxjJqepf2LdPVl7Tx84KKbKgwxChX6qt7BU/+/BHphVrUweXtCgxAmsyA6Qgh
	9t2cJpeBNvbZStGGGo6m4/2QeSaMfEoxamA5OyExMDtPAdoQXYJ4P1FMXViu9MNy/EI1dYU/qH9
	i2pJ5yQOHeE/0xqQ==
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr208229785ad.58.1798539337247;
        Tue, 29 Dec 2026 02:15:37 -0800 (PST)
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr208229535ad.58.1798539336736;
        Tue, 29 Dec 2026 02:15:36 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:36 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:45:21 +0530
Subject: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking system
 from USB events
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=4939;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=G54XKt3mnhIU2d/I0ppLX0LbDR6z0hvBz7r1KCMlPYs=;
 b=uIQ/ihX2luqP/dfPyRwCvQZq2mb/av5X2jefJRwhmag5KCZr8HxH4znVP2okqDfboveil2GeA
 INdFUKq0kXCBGqiI4qYstQrq7ynSqtkp9Te3m1aVGBpihcDRZUoMCBZ
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-GUID: ni4QGMJMRLbpl1vcfymYZqnQeHOpM1w1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX1vSrCnf0p+01
 wv+t3SHvRiKaunq4HVNc14Mc406/kzEukZCqIORfS1sqnTi4PQVARFjashAta4tOMkzbGD7yw1J
 K+EDuZIDFRgMBoA+FIyraSwvzX9yu+A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX2vfkcX8X831T
 a5ulvyj4Bl9vkQSHLNWDrNKWK2+EM6ZpzfwJMm2w0zCnMSfgAICffACCpavxGow7Q4HPp1Z7Knj
 PsupEGLOBd3D93N6d/ArlC0sUdiI61OyriCFixb50j5mJOnSzp/PiYLeUmn7KjCIspAA3SvoTZW
 9Rd18swew2VMS5vLxAIa7wfrtHzW/31EMxt6zOABSO/s2ddCrx4ienfqgnq9xIM3lZUjQa2VRJw
 eSnl9lBf992dDSMr/n6HBQI1HW8EKtlDat7mLPCXqEGbEmQTNHqZkJT9e0jzJjor6Q3tqlxfdg2
 Gz91nDMwR0P9wlRpXdrBIk/Og7tKEGo8xKi1s7eVS7ghyW35uYh+j1SCksI698d6YX+UzHAyGyF
 GhoeRsPmYgVLNwusl27iKJClQ7QQllH3c4I8go9n4jAlMkEL3O7XTw4nYOiz7t3M/v02YoMXpG6
 1lSSBJSp294eOUCpT8Q==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33884a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Wkl-ysU38rP3iHd-tyYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ni4QGMJMRLbpl1vcfymYZqnQeHOpM1w1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290040

The Type-C port IRQs (VBUS change, CC state change, attach/detach,
etc.) are requested without ever being marked as wakeup sources, so
connecting or disconnecting a USB cable cannot wake the system from
s2idle suspend.

Add support for marking the Type-C port as a wakeup source based on
the new "wakeup-source" DT property, so VBUS and cable attach/detach
events can wake the system from suspend.

Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 4 files changed, 55 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..a3bbf596136f 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -124,6 +124,23 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	return tcpm->port_suspend(tcpm);
+}
+
+static int qcom_pmic_typec_resume(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	return tcpm->port_resume(tcpm);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(qcom_pmic_typec_pm_ops,
+				qcom_pmic_typec_suspend, qcom_pmic_typec_resume);
+
 static void qcom_pmic_typec_remove(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
@@ -154,6 +171,7 @@ MODULE_DEVICE_TABLE(of, qcom_pmic_typec_table);
 static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 		.of_match_table = qcom_pmic_typec_table,
 	},
 	.probe = qcom_pmic_typec_probe,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820c9187..f4245a18be07 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,8 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	int (*port_suspend)(struct pmic_typec *tcpm);
+	int (*port_resume)(struct pmic_typec *tcpm);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..599ad1a945ba 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -701,6 +701,34 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	if (!device_may_wakeup(pmic_typec_port->dev))
+		return 0;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		enable_irq_wake(pmic_typec_port->irq_data[i].irq);
+
+	return 0;
+}
+
+int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	if (!device_may_wakeup(pmic_typec_port->dev))
+		return 0;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		disable_irq_wake(pmic_typec_port->irq_data[i].irq);
+
+	return 0;
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -781,6 +809,10 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
+
+	device_init_wakeup(dev, of_property_read_bool(dev->of_node, "wakeup-source"));
 
 	return 0;
 }
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
index 2ca83a46cf3b..3bcceae3b674 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
@@ -32,4 +32,7 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct regmap *regmap,
 			       u32 base);
 
+int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm);
+int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm);
+
 #endif /* __QCOM_PMIC_TYPE_C_PORT_H__ */

-- 
2.34.1

