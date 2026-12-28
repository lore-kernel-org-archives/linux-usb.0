Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451968;
	b=o2cgxquV3TLN7GKhXxrHqpXEzy38Tc8gnrVuLHixNf+4TPt65WhJZz0chMaV5LW4UT5z
	 scv9QKnOUDIa2lo8UnPHNWVA+zgj8ylL76IWpjf0hoyVYfJ/9P6iPAEXDaC2ckTvPeHOH
	 WHPnVCEXn9TfPVFGYDGEorbH3aLF0LAgswRXIEs2+QlZbg3iiQjpLFltnKfxs6gg5dGkx
	 r4fv4n54fFgt1KD6BAdFN3mtEmbL6VSmX4nA/lNOlFC9Mh3f3eg+SltMnICdgxRVaeSwC
	 pstjR5jYc+WHTFaIa5aM54SIpIy6q66Ll/PNhxI2/aDVqwm6xirZ/4Mr4RcrucZelQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j+6KGwrVLlNE0JmO48+fnQzppeEb+vHQpXynWpRMG4M=;
	b=zKvzvSyZazXEHGcUlegJ2puhTTrS79bYeJvvT48HXHyV1efLpSJKNZfaZrnOITIhnGYX
	 RcEgx+qPk4d3/GMmlLg6o4uz8XP4wnzw/gBA3BRdHs1GdgGwMbstqN5wShMOEb25qE11H
	 wSryBZ695XN9+amI1OfAREG0+nLPF+hgCCDvrNuIBB888rPkT7gREMHkZLoK5pf4wIfLO
	 Ei4XlwC158hgC1kn7vnIrR12ZmPwTO1AYXHX3FnLEC7nPwNiv9KFWBVcEBub9qdhz9of6
	 k2E42fB5HFUDCN+zL/HI3m5xUDZrY65r8yX66upGsufdAfoXgXUVX9GcsKorctafPJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DFeb4XD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aU5XGtgi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C32606A684
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C32606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DFeb4XD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aU5XGtgi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxla3241518
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j+6KGwrVLlNE0JmO48+fnQzppeEb+vHQpXynWpRMG4M=; b=DFeb4XD/vKNuYDcX
	L+dS/Ejle/ywhR6sLFm8nNByWvzZMFTRXe0RVNze8CkZZdCrVy5uLWW3LRED+v2e
	/+79c1FXJo4GqqiTKAYRvLPT6CMaWC09oiN3x2WHf0x7PDsQdW5qg91zgto6NeHb
	gtus+UB6t9IMTqj6U2benR0D2GD30dkg22S9C0DWiQjoexQFV9NuHsvEdRlL996S
	TndAnOGUnFULcOf0XxLcASSBUNbt9O55QrcWfN93xaoc8/wawIQfpneUWNf7UeD3
	+gdZwZfLoH3ICAcQtHcKBVLIctpo4uyc3NruX4Eysnze4sCPLLbezSBTyd49rogQ
	uPEgzw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmw04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so1373420a91.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 01:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451966; x=1799056766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+6KGwrVLlNE0JmO48+fnQzppeEb+vHQpXynWpRMG4M=;
        b=aU5XGtgivzd5WwjFB4t5z82gbHt05EsKM55cHSYSPkxNB3fBGY9eIipZVbNATFew8w
         qHOhN0A2l1/UPx/lsZ9gI2mFyyJlB3CVLqFwSbwV7TkMzYvJ1oJnnUg1pFrhxvjvWO0Q
         qigkOrcqo5okLPIMVvW2VsvQk2kZDPt83jTT0zwZpUqWEDAlEliRE11CkpPoQoUkWx1H
         2KSR1dszS6KWch/wS6aJUSz5XnZ4YjvUFOi1eZ/x2p4u4tlKOqUaNJDeHoPFJc4etiyP
         9K4KwAEMLNxfTft4Swu4S8BrVg6xec3UYvb8dqZfPdDi15rOxQy8KZ/vwqtDgb6XNnaX
         0reA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451966; x=1799056766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+6KGwrVLlNE0JmO48+fnQzppeEb+vHQpXynWpRMG4M=;
        b=tPvMhkOEEYnGIb2iJWZvEsAz/+9KkG5L5VVofDp9FhAvzCtCU7ZNLNRJk50qz9g20n
         mh0yPr39O/TPyz/U8468lq2O7Zi0019va+EP1q0nKTHV6Q/Zhg3VTqpDQ5njANRgvtrY
         4LcYmSw0AW0MMnDw7Faep8p2RgcWfuvLug6bZTyDk9mp/ytRYe+6kHcc8AuE0POHqPY6
         GMEvbNGMuRfCPWbcJJmYNAgPFS65GSdqhxWqnm5whxiNCRBS1KCSCl+xrr6p4aGyr/gp
         dwAO2Pdkdfzn1VmKdL/cvc1yPZAEJbsKv1zIbxyeDkYShxLJcQImXw8LtZAnJtquuy3v
         qn/A==
X-Forwarded-Encrypted: i=1; AL+hErEN3r/ogON+90vZXz6qlzZXIJthDTAZdPr6hIEAuim4t0u57w2XI1XOoVqd6pPIjsHsMWRqATVTY04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJV0nWxcnBIcANeaQYmNYZ5q7UoXlna7L3ZqtuGcTabY/GIFYd
	Mqgd38KPlt3Wt+JPVdpfGfVWgQ52/sJwrzSoVweO6w0gM4ClnLoBbu4yNcHfkr9QpAMx0d540dJ
	Q2h66RjFQXbECYT6+Hs4C5KgolM011ODCY64yicHsLvIwueSOYqhyL0A5moGdmA==
X-Gm-Gg: AZFdTZeJB1smwrvDJi+hEYS/PBX+yRsHIcjQWHc0WfxrAV7rvl8k98NwJWJ7ySa2tg0
	CXuPBMydjyK1C1x2DnhLom/Gjz4SjbtOCSUu6MI+JUXyRCc+5sUvqujFm9cbODWRwXlsxlaQX1L
	X4skWbOpFXbv4N3TFPiSR5vsnMuu5oKGzFMM/rUHP4d+C+92GS2NzqeIlGFKw0NaCQeG4c/9ur+
	TIsqfn4T6S24wjrQhg86wyhUOgHfSGue2OTQNDZped1C/Qt7fNjvG1Tg4F9EwU7hytEyhZyLp3z
	LqPqJRXqwEb+C6EnsExC5gh0kfqb8L9bgv0og0WKaQKe6gjS+VJcKcKv76fUVnUCEzd3lpzHvhF
	/y8iqLAqWY+d6Kue1oOC+o5GDcU6dxsVcDvKH3Pv+aHR65Ek8Deu/8fWqQfaGxZtsmGNP2I5bNK
	Ossw9qwvc83sW55w==
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3668728a91.20.1798451966427;
        Mon, 28 Dec 2026 01:59:26 -0800 (PST)
X-Received: by 2002:a17:90b:384a:b0:3bc:7325:1d9b with SMTP id 98e67ed59e1d1-3bc73251e81mr3668707a91.20.1798451965921;
        Mon, 28 Dec 2026 01:59:25 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:25 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:29:02 +0530
Subject: [PATCH 2/3] usb: typec: qcom-pmic-typec: support waking system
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
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=4882;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=ObU4TuWicc4iqQ7us8JqAJPXk0J7HgrDX2OLW9TxX/k=;
 b=GUqakDcdyk2ibzD4QCXJ8Mbg3Hvu8Ij0yoME/fXAxj+6ir2G1R4O0qpWnrRq4AHl9ZPyamuvf
 jPhbMOavAUGCR/UTjr5ZCi49zBeXN7TN//Kpkas4WfzBUMKvXU4/TOk
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b3232ff cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Wkl-ysU38rP3iHd-tyYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: oFymQiOOAovn3JMxuijj_CCyYpn_MgpW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX/odNTzgCCPfT
 CmH4mGjP9LkwLvf+BzvQMW3UUUX4mufMI6U8QD/E9CA9uHuYKJLSQahUvzVg9uMaywoW0JDuDAB
 oywt43Opqb5OH32tkUtm0yuMpPAoAOc=
X-Proofpoint-ORIG-GUID: oFymQiOOAovn3JMxuijj_CCyYpn_MgpW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX0nUi82HIXt8v
 OV4W4n6AXzashBtLyHaBlNqKu9NpVP3olAIAXgvAF8B1ZuNhRALSbQ5TkRo2NENhVdtc3tM5pli
 xzpUQNBOl3MrZ7T68j38VOMgTeF0SPC4T6lg3sWUhDl+Wo82vg+zfkD0g1Z4VDTcYNW0fH/JKxQ
 RlzjJicTNz83q06vzi7LZdQWoUED065fFtpXPRF56NWNjfC+AfC64jHZ0oatXxr+YBeyXhq63fi
 kaJMU6LxCV49oxrJS2KJjPgQBG/BJ481Swg69vtyKMTfseXd19edO+qvHqCSa8nQf7O9vR/2a75
 39OqJlNkO0Hipd5+eBmfSFIXpvuaa9oCJDSkSXvKQHvXpAXmlzM+UXiON/SGTQnKLvRJcZ2mVjw
 6hQbgxaJEkFXoPMd9U+YVSv9AldH+Xcy5puxQBK2H2A/4GYhUzSp6NZh7+hZ8TPiQO6nBO2uLZc
 /q9fxxq664blD4pKuUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038

The Type-C port IRQs (VBUS change, CC state change, attach/detach,
etc.) are requested without ever being marked as wakeup sources, so
connecting or disconnecting a USB cable cannot wake the system from
s2idle suspend.

Add support for marking the Type-C port as a wakeup source based on
the new "wakeup-source" DT property, so VBUS and cable attach/detach
events can wake the system from suspend.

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

