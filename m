Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465913;
	b=RsLx+Iadhl7zE3d89p30BO99uHJx8WZUO6m9vlG9miNzdKzbnMU1PQNegtX/WeLKUknS
	 Iby3miSt/fUOrpzEXxXQRXRACyQmuw8LknqDPTVGKwQybpsSGA/gw93Xh5OD4MhaiNQN9
	 zjdyaDsZmedSurhlkJTPxNkwEdIMGwGOne+XNIydJrnnXWdJ35n0llOLTYzI0vhK9vAId
	 7MCqvJAwFrbjFoodyBAjWyPmWe4p+MJ7chdyPO1O6lO+eGgRweo41UbAZQSXLgUplowIA
	 qVBXgm16V7i4DljFgTU0pjf8dCD7rQ44pvJWc6XsKXtjTrBAORWnJrZVPuco22rb1Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kj+TCaWzgMaFqtj7ofMPhWDgUrjBGc9DxwrEpzAFFiU=;
	b=g/Fb/FxYL4c5oWPwEbGYKWQfnCn0Rw9f8hOIEWESx0Jw6hUOFRI5snbm/8pFvSggYz31
	 by/OisQDLgaMFJaPCqsXEZE8laF/yArqRs0wAnpjkquRoGGLmtChSzelW2A+bpNsNAATb
	 Q/9w/owfjz1Oh7U6TpVZ04e+B8WaWpXlOa9VIUYxMwiDIhvnme8+Ht+FSbbdZxMkZzLoQ
	 InUCNgUprLK3ra7C4wO9dcxbFdKM7FmsFhE+Ea2qw8tKxuwK2/CdVp9WR6BBWLI2Ogv8j
	 zR/wJ4uqbGJOlcnm/4ksmeM10I70LkZSoHepOkqJMFmV3KGzZrVkiSrG6e5p+5eNgmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dUYptcY9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJKwTIcc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1139F606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1139F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dUYptcY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJKwTIcc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpdxv1101064
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Kj+TCaWzgMa
	Fqtj7ofMPhWDgUrjBGc9DxwrEpzAFFiU=; b=dUYptcY9mMfdlwWZFT2sbBRRxJ5
	27Jl377Vo7AIoCs+9rQURILILhVHBh3KbUePwXqKyhCKuIw+iP/r7ySv2FaSRk2H
	M2aZDR5Tk73G+nk6U/6MCWfPRuoqby+dwQlNHugp2QJSgwmNpEiC8oi9+n3wNtSr
	b3aDQUQLSLGhdcjBM3bRD4A+1Kv3dSftWOvjeClSetCGjbkZMNcQUf/xM4cMCf03
	iiFG791zeIYSPmDVX7j9wcWhQgJDUIB0UUiRz0qouu5RY2blbnBMcCT2LIYpA3KO
	lTq63+zqGWcvFF81iWSXgKTvzBRmzipququQXRzmZArWi6j4n3LG9mYDfiA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjw8xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso1278903a91.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 05:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465912; x=1799070712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kj+TCaWzgMaFqtj7ofMPhWDgUrjBGc9DxwrEpzAFFiU=;
        b=YJKwTIccuBFYbKjM/eQyydGtU8Jt3BfkpIrWjTAlKWbzatyerRVWQBnrFnLt2A2s+K
         Alf0XCWCZ5AxfOm2Uajhm8Uk9IJCM1KiuthO9DwsjZgZSkV7o3mliKlFoGs8YykSb+TC
         UVfyMnt6IWf/PWkhOohrnrbCrN/Le6BGHN+BjvH3kFPL5mWWIdrWfg21ue9Lqq6ekw1Y
         ZKQ+wqo4hHt4Q1bEKQCPeiIbAaIvjMCPgBi7R9LRSyZISPwAJZEPgqagqPyQod5VJEQA
         22OfnaYrb214EAo9H+MHIy+YlRUDhfUoDAG3fkNouthg9ZUO1sFeq8ZsgWQen1wgpjM4
         ngTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465912; x=1799070712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kj+TCaWzgMaFqtj7ofMPhWDgUrjBGc9DxwrEpzAFFiU=;
        b=YyEr1FzGyQ4GbJSgIyw7FzJiGkPJtivITELTKWukHaLpR3rFWlX8JrkDi4Rt7SMxXH
         8ROMLpd9A30hyeaG4nJd3YWS8U6+5N5ulqGx8UnHlHIykZDiin6n1AbfWHJ6lFS6mKTb
         RwD/wHrmUEjgt2o3zztJUvxWaaOm9+csve/W7eXa2DyJ/kn8thhA387XriKG6lbe7yb0
         0vLLJRJDaQlUMzotUfNlw8QgVX8PQUzrMF5P/YS3LKa4pVabQLfB221b3Cft5MFYiD3s
         DzJIoLOjquj8KHCsb3qsbSlR4Rc2E4T4i47aJnmvNtsAuwLigaJj/IDsSyTdpSIyLtZ2
         EaDg==
X-Gm-Message-State: AB4q+uEz8mV3TfjcYhr3T5li5qMAFAneWGgQH8l2GQuz1w3fbUmuqCqE
	Icd94JIyTpHvE4xSxt+z08pDG+WVshn+LH5PASVU7LWNYjp2UI1LAL5SnKH91ngcRqyiO4UXn4d
	xE5KlcMhdi+kd0AXDI8UcMg4V0mlXJLOYedVpCi1I7p1D3iyy7WeT8shZhNibH827820jW1I=
X-Gm-Gg: AZFdTZdiDnAWhmD3aNprtmr3fgaP6loMdCY5bWDQNi9GWKXaS2jyS83O77BsL7Kj38k
	F08trw7em4ndiplWzMn2F5959q0pdA1utE2Toiz56CASOXK9V9haD6f3V/1LBuq1rSmY5t66Toy
	gSgrcaLQ39sBoAifKX2nRpnQ9Q+Lar389ErO+BNNRcjwD+3nYZzhvAETLh7HmLfvIeH3n86rLC3
	cEBBsfPoxVj5tnQg/rnu5glgo4SoCDyjHNJqsi+W+jn5NftRotajdMAjXYvWhA5iYzVmnjrVru3
	JHfkumFtiFdzZ4Q3IhjZbTu5TlseeSNBMOuLbD0E8MgS+hLXZB29rzkAL0hP94Mds+DFyUbYe+n
	XMD7Mva2OoT7Td2JJh6qnkbJRQlfn+36+q5T0Id0JFFks04yZDCY29Cf1LBK2MGCf264/prrZW1
	CJ4JUEs1RbDnZ95vU=
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr4216557a91.59.1798465911330;
        Mon, 28 Dec 2026 05:51:51 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr4216535a91.59.1798465910702;
        Mon, 28 Dec 2026 05:51:50 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:50 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 5/6] usb: dwc3: qcom: Support firmware-managed resource states for power management
Date: Mon, 28 Dec 2026 19:21:14 +0530
Message-Id: <20261228135115.2721732-6-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX3KRVWY9jxKcP
 /M6GgndGe4r25LVY+OOgNZUOukjJKnCEQWDrfeiSdtSryX+VvghqHOVzCZa7j6jm5o0yHIZCiPh
 AJxPIgEyCrrbPTnq3AuGf4cJWShK5+A=
X-Proofpoint-ORIG-GUID: K_X0TdD6vrki94fAIPqEqZ2-DDmgTDKi
X-Proofpoint-GUID: K_X0TdD6vrki94fAIPqEqZ2-DDmgTDKi
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b326978 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=wu-IwsCdPRN65cmsMEEA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX7x+P9kQ5NNbL
 qhGBHev3norts1Eem1Kdg0bfbLwWrSFEQXeoRk3iu4h5QE7BS8NcUfQKyioWtUqpu5y1i6jwMUa
 NFGKVSnoYhMy95+1jOYHDNONfOvxO2Jcm4F6XyLRZVczcwI1UGzvlbMDmp5cMcddY6uAhBmOWgO
 BN741K6Ve1RAnZXNdz5zDqhjHejaXNYt0B2tpvT8DZmtnMlvJPar83vpPM8g8Xg8Aqo5e4/N19o
 er2NZe3gsG9bQNmtfQ+kJJjxWy/YMKq40R3Arxf4uOG5odeM94gl0/AlH0dDnzSHe56rodkbf6A
 Lo73AuUJwWO0gFDCMysPvOgnUGiilEjBAz/XdJT6RTShBcaSnxQNKANgLgzJCJK9UQ8wWtFCE9T
 1RLL0EVyumR/QXx/ILXA77d082Sa5pITySH5BnQrCXbWCXmVqJg7IcHtGQ8uRPFfar0Yoo4MW2q
 29xg+OLS/0UkCHOZ+iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

On SA8255P, clocks, regulators, resets, TLMM and interconnects are owned
by firmware and exposed to Linux as two SCMI-backed power domains:

  - "power": the GDSC supplying the controller
  - "bus": clocks and interconnects used for data transfer. Register
    accesses through the controller also need "power" to be on.

Vote the domains directly through runtime PM, "power" first on enable and
"bus" first on disable. Runtime suspend votes only "bus", as "power" has
to stay on for accesses that can happen while runtime suspended. System
suspend drops both. The driver does not assume what state firmware or the
bootloader left the domains in before probe.

The clock and interconnect handling in probe, remove, suspend and resume
moves behind dwc3_qcom_resources_enable() and
dwc3_qcom_resources_disable(), which vote the domains on firmware-managed
platforms and use clocks and interconnect paths elsewhere. The
interconnect paths are not requested for firmware-managed platforms.
The probe error path, and remove and shutdown on existing platforms,
now disable the resources through the helper, which also disables the
interconnect paths before they are released. Clear the path handles when
dwc3_qcom_interconnect_init() fails, so the unwind does not touch handles
that were released or never obtained.

Attach the domains with devm_pm_domain_attach_list() and
PD_FLAG_NO_DEV_LINK. A device link would tie both suppliers to the
consumer's runtime PM state, which cannot express "bus only" for runtime
suspend and "both" for system suspend, so the driver manages the usage
counts itself.

Record the votes in power_voted and bus_voted. Runtime suspend keeps the
"power" vote, so system suspend releases only what is held and resume
votes only what is missing. This keeps them balanced when system suspend
runs on an already runtime suspended controller, and when a resume fails
after the votes were dropped. System sleep holds a PM core usage reference
on the genpd virtual devices, so the put and get only change the usage
count and the genpd noirq callbacks do the power transitions.
pm_runtime_put_sync() drops the count even on error, so a failed vote-off
is only reported: failing suspend would leave the driver believing the
vote is still held and unbalance the next pair.

Suspend, resume and remove change the votes and can run concurrently, so
pm_lock serializes them. Set pm_suspended before the votes are dropped, so
a wakeup interrupt that was already pending does not runtime resume the
controller afterwards. The interrupt handler does not take pm_lock, hence
READ_ONCE()/WRITE_ONCE().

If the runtime resume at the start of remove fails, vote the domains on by
hand and finish the controller reset that a failed system resume left
undone, so the children are not left registered with the controller
powered off. If voting or the reset fails, drop the votes still held and
skip the teardown, as the controller cannot be accessed.

Enable this for the "qcom,sa8255p-dwc3" compatible. Existing platforms
keep direct clock and interconnect control.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 412 ++++++++++++++++++++++++++++++-----
 1 file changed, 353 insertions(+), 59 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index a3437d44299d..91f4d638b0b0 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -9,10 +9,13 @@
 #include <linux/clk.h>
 #include <linux/irq.h>
 #include <linux/of_clk.h>
+#include <linux/cleanup.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -72,6 +75,7 @@ struct dwc3_qcom_port {
 
 struct dwc3_qcom_priv_data {
 	bool power_lost_in_suspend;
+	bool fw_managed;
 };
 
 struct dwc3_qcom {
@@ -97,6 +101,30 @@ struct dwc3_qcom {
 	bool			power_lost_in_suspend;
 	/* Power was lost in system suspend and the reset is still pending */
 	bool			state_lost;
+
+	bool			fw_managed;
+	struct dev_pm_domain_list *pd_list;
+	/* Serializes suspend/resume and the power vote below */
+	struct mutex		pm_lock;
+	bool			power_voted;
+	bool			bus_voted;
+};
+
+/* Firmware-managed power domains, indexed in pd_list->pd_devs[] */
+enum dwc3_qcom_pd {
+	DWC3_QCOM_PD_POWER,
+	DWC3_QCOM_PD_BUS,
+	DWC3_QCOM_NUM_PD,
+};
+
+static const char * const dwc3_qcom_pd_names[] = {
+	[DWC3_QCOM_PD_POWER]	= "power",
+	[DWC3_QCOM_PD_BUS]	= "bus",
+};
+
+static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
+	.power_lost_in_suspend	= true,
+	.fw_managed		= true,
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -190,6 +218,182 @@ static int dwc3_qcom_interconnect_disable(struct dwc3_qcom *qcom)
 	return ret;
 }
 
+/*
+ * Firmware-managed resources
+ *
+ * Firmware owns the clocks, interconnects and GDSC and exposes them as two
+ * power domains:
+ * - DWC3_QCOM_PD_POWER ("power"): the GDSC supplying the controller
+ * - DWC3_QCOM_PD_BUS ("bus"): clocks and interconnects, which also need
+ *   "power" to be on for register accesses to succeed
+ *
+ * The domains are voted directly from the PM callbacks. Runtime suspend keeps
+ * the "power" vote, so the driver records which votes it holds (power_voted,
+ * bus_voted). This keeps the votes balanced if a system resume fails after
+ * they were dropped. pm_lock serializes the callbacks that change them.
+ */
+
+/**
+ * dwc3_qcom_domain_attach() - Attach power domains
+ * @qcom: Pointer to the dwc3_qcom structure
+ *
+ * Attaches power domains for firmware managed resource handling. The
+ * domains are detached automatically when the driver is unbound.
+ * Returns 0 on success, negative error code on failure.
+ */
+static int dwc3_qcom_domain_attach(struct dwc3_qcom *qcom)
+{
+	struct dev_pm_domain_attach_data pd_data = {
+		/* Runtime and system suspend need different supplier states */
+		.pd_flags	= PD_FLAG_NO_DEV_LINK,
+		.pd_names	= dwc3_qcom_pd_names,
+		.num_pd_names	= DWC3_QCOM_NUM_PD,
+	};
+	struct device *dev = qcom->dev;
+	int ret;
+
+	ret = devm_pm_domain_attach_list(dev, &pd_data, &qcom->pd_list);
+	if (ret != pd_data.num_pd_names)
+		return dev_err_probe(dev, ret < 0 ? ret : -ENODEV,
+				     "domain attach failed (%d)\n", ret);
+
+	return 0;
+}
+
+/**
+ * dwc3_qcom_power_domain_put() - Vote the power domain off if it is held
+ * @qcom: Pointer to the dwc3_qcom structure
+ *
+ * pm_runtime_put_sync() drops the usage count even on error, so only warn.
+ * Failing the caller would make it think the vote is still held and
+ * unbalance the next get/put pair.
+ */
+static void dwc3_qcom_power_domain_put(struct dwc3_qcom *qcom)
+{
+	int ret;
+
+	if (!qcom->power_voted)
+		return;
+
+	qcom->power_voted = false;
+
+	ret = pm_runtime_put_sync(qcom->pd_list->pd_devs[DWC3_QCOM_PD_POWER]);
+	if (ret < 0)
+		dev_warn(qcom->dev, "failed to disable power domain: %d\n", ret);
+}
+
+/**
+ * dwc3_qcom_domains_get() - Vote the firmware-managed domains on
+ * @qcom: Pointer to the dwc3_qcom structure
+ *
+ * Votes the power domain, then the bus domain, skipping any that is already
+ * held.
+ * Pair with dwc3_qcom_domains_put(). Runtime PM usage counting keeps a domain
+ * on for as long as it is needed, regardless of the state firmware left it in.
+ * Returns 0 on success, negative error code on failure.
+ */
+static int dwc3_qcom_domains_get(struct dwc3_qcom *qcom)
+{
+	struct device *power_dev = qcom->pd_list->pd_devs[DWC3_QCOM_PD_POWER];
+	struct device *bus_dev = qcom->pd_list->pd_devs[DWC3_QCOM_PD_BUS];
+	bool power_taken = false;
+	int ret;
+
+	if (!qcom->power_voted) {
+		ret = pm_runtime_resume_and_get(power_dev);
+		if (ret) {
+			dev_err(qcom->dev, "failed to enable power domain: %d\n", ret);
+			return ret;
+		}
+		qcom->power_voted = true;
+		power_taken = true;
+	}
+
+	if (qcom->bus_voted)
+		return 0;
+
+	ret = pm_runtime_resume_and_get(bus_dev);
+	if (ret) {
+		dev_err(qcom->dev, "failed to enable bus domain: %d\n", ret);
+		if (power_taken)
+			dwc3_qcom_power_domain_put(qcom);
+		return ret;
+	}
+	qcom->bus_voted = true;
+
+	return 0;
+}
+
+/**
+ * dwc3_qcom_domains_put() - Vote the firmware-managed domains off
+ * @qcom: Pointer to the dwc3_qcom structure
+ * @bus_only: If true, leave the power domain untouched and only vote bus
+ *
+ * Outside system sleep, bus is released before power, as bus accesses need
+ * power to be on. During system sleep the PM core holds a reference on the
+ * domain devices, so the order is set by genpd's attach order instead.
+ */
+static void dwc3_qcom_domains_put(struct dwc3_qcom *qcom, bool bus_only)
+{
+	int ret;
+
+	if (qcom->bus_voted) {
+		qcom->bus_voted = false;
+
+		ret = pm_runtime_put_sync(qcom->pd_list->pd_devs[DWC3_QCOM_PD_BUS]);
+		if (ret < 0)
+			dev_warn(qcom->dev, "failed to disable bus domain: %d\n", ret);
+	}
+
+	if (!bus_only)
+		dwc3_qcom_power_domain_put(qcom);
+}
+
+/**
+ * dwc3_qcom_resources_enable() - Enable clocks and interconnect, or vote domains on
+ * @qcom: Pointer to the dwc3_qcom structure
+ *
+ * Returns 0 on success, negative error code on failure.
+ */
+static int dwc3_qcom_resources_enable(struct dwc3_qcom *qcom)
+{
+	int ret;
+
+	if (qcom->fw_managed)
+		return dwc3_qcom_domains_get(qcom);
+
+	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
+	if (ret < 0)
+		return ret;
+
+	ret = dwc3_qcom_interconnect_enable(qcom);
+	if (ret)
+		dev_warn(qcom->dev, "failed to enable interconnect: %d\n", ret);
+
+	return 0;
+}
+
+/**
+ * dwc3_qcom_resources_disable() - Undo dwc3_qcom_resources_enable()
+ * @qcom: Pointer to the dwc3_qcom structure
+ * @bus_only: Firmware-managed only: leave the power domain untouched
+ */
+static void dwc3_qcom_resources_disable(struct dwc3_qcom *qcom, bool bus_only)
+{
+	int ret;
+
+	if (qcom->fw_managed) {
+		dwc3_qcom_domains_put(qcom, bus_only);
+		return;
+	}
+
+	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
+
+	ret = dwc3_qcom_interconnect_disable(qcom);
+	if (ret)
+		dev_warn(qcom->dev, "failed to disable interconnect: %d\n", ret);
+}
+
 /**
  * dwc3_qcom_interconnect_init() - Get interconnect path handles
  * and set bandwidth.
@@ -202,10 +406,16 @@ static int dwc3_qcom_interconnect_init(struct dwc3_qcom *qcom)
 	struct device *dev = qcom->dev;
 	int ret;
 
+	/* Interconnects are managed by firmware */
+	if (qcom->fw_managed)
+		return 0;
+
 	qcom->icc_path_ddr = of_icc_get(dev, "usb-ddr");
 	if (IS_ERR(qcom->icc_path_ddr)) {
-		return dev_err_probe(dev, PTR_ERR(qcom->icc_path_ddr),
-				     "failed to get usb-ddr path\n");
+		ret = dev_err_probe(dev, PTR_ERR(qcom->icc_path_ddr),
+				    "failed to get usb-ddr path\n");
+		qcom->icc_path_ddr = NULL;
+		return ret;
 	}
 
 	qcom->icc_path_apps = of_icc_get(dev, "apps-usb");
@@ -240,6 +450,9 @@ static int dwc3_qcom_interconnect_init(struct dwc3_qcom *qcom)
 	icc_put(qcom->icc_path_apps);
 put_path_ddr:
 	icc_put(qcom->icc_path_ddr);
+	/* Leave no stale handles for the error unwind to disable */
+	qcom->icc_path_ddr = NULL;
+	qcom->icc_path_apps = NULL;
 	return ret;
 }
 
@@ -411,7 +624,9 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 	/* System suspend powers the controller down, runtime suspend does not */
 	bool power_lost = qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg);
 	u32 val;
-	int i, ret;
+	int i;
+
+	guard(mutex)(&qcom->pm_lock);
 
 	if (power_lost)
 		qcom->state_lost = true;
@@ -424,6 +639,15 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		 */
 		if (dwc3_qcom_is_host(qcom) && !wakeup)
 			dwc3_qcom_disable_interrupts(qcom);
+
+		/*
+		 * Only the bus domain is dropped while runtime suspended. Drop
+		 * the power domain too if it is still held, so that system
+		 * resume, which votes both domains back on, stays balanced.
+		 */
+		if (qcom->fw_managed && !PMSG_IS_AUTO(msg))
+			dwc3_qcom_power_domain_put(qcom);
+
 		return 0;
 	}
 
@@ -442,11 +666,8 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 					i + 1);
 		}
 	}
-	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 
-	ret = dwc3_qcom_interconnect_disable(qcom);
-	if (ret)
-		dev_warn(qcom->dev, "failed to disable interconnect: %d\n", ret);
+	dwc3_qcom_resources_disable(qcom, PMSG_IS_AUTO(msg));
 
 	/*
 	 * The role is stable during suspend as role switching is done from a
@@ -464,12 +685,33 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 	return 0;
 }
 
+static int dwc3_qcom_reset(struct dwc3_qcom *qcom)
+{
+	int ret;
+
+	ret = reset_control_assert(qcom->resets);
+	if (ret) {
+		dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
+		return ret;
+	}
+
+	usleep_range(10, 1000);
+
+	ret = reset_control_deassert(qcom->resets);
+	if (ret)
+		dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
+
+	return ret;
+}
+
 static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 {
 	bool wakeup = dwc3_qcom_wakeup_enabled(qcom, msg);
 	int ret;
 	int i;
 
+	guard(mutex)(&qcom->pm_lock);
+
 	if (!qcom->is_suspended)
 		return 0;
 
@@ -481,6 +723,16 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
+	/*
+	 * With firmware-managed resources the controller can only be reset
+	 * while its power domain is voted on.
+	 */
+	if (qcom->fw_managed) {
+		ret = dwc3_qcom_resources_enable(qcom);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Only system suspend loses power; runtime suspend keeps it, so there
 	 * is no state to recover on runtime resume. Go by the recorded loss
@@ -488,29 +740,21 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	 * the next resume, whichever kind it is.
 	 */
 	if (qcom->state_lost) {
-		ret = reset_control_assert(qcom->resets);
+		ret = dwc3_qcom_reset(qcom);
 		if (ret) {
-			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
+			if (qcom->fw_managed)
+				dwc3_qcom_resources_disable(qcom, false);
 			return ret;
 		}
+	}
 
-		usleep_range(10, 1000);
-
-		ret = reset_control_deassert(qcom->resets);
-		if (ret) {
-			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
+	/* Firmware-managed domains were voted before the reset above */
+	if (!qcom->fw_managed) {
+		ret = dwc3_qcom_resources_enable(qcom);
+		if (ret)
 			return ret;
-		}
 	}
 
-	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
-	if (ret < 0)
-		return ret;
-
-	ret = dwc3_qcom_interconnect_enable(qcom);
-	if (ret)
-		dev_warn(qcom->dev, "failed to enable interconnect: %d\n", ret);
-
 	/* Clear existing events from PHY related to L2 in/out */
 	for (i = 0; i < qcom->num_ports; i++) {
 		dwc3_qcom_setbits(qcom->qscratch_base,
@@ -537,7 +781,7 @@ static irqreturn_t qcom_dwc3_resume_irq(int irq, void *data)
 	struct dwc3 *dwc = &qcom->dwc;
 
 	/* If pm_suspended then let pm_resume take care of resuming h/w */
-	if (qcom->pm_suspended)
+	if (READ_ONCE(qcom->pm_suspended))
 		return IRQ_HANDLED;
 
 	/*
@@ -799,8 +1043,14 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	qcom->dev = &pdev->dev;
 
 	priv_data = of_device_get_match_data(dev);
-	if (priv_data)
+	if (priv_data) {
 		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
+		qcom->fw_managed = priv_data->fw_managed;
+	}
+
+	ret = devm_mutex_init(dev, &qcom->pm_lock);
+	if (ret)
+		return ret;
 
 	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
 	if (IS_ERR(qcom->resets)) {
@@ -808,29 +1058,38 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 				     "failed to get resets\n");
 	}
 
-	ret = devm_clk_bulk_get_all(&pdev->dev, &qcom->clks);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "failed to get clocks\n");
-	qcom->num_clocks = ret;
+	if (!qcom->fw_managed) {
+		ret = devm_clk_bulk_get_all(&pdev->dev, &qcom->clks);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to get clocks\n");
+		qcom->num_clocks = ret;
+	} else {
+		ret = dwc3_qcom_domain_attach(qcom);
+		if (ret)
+			return ret;
+	}
 
-	ret = reset_control_assert(qcom->resets);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to assert resets, err=%d\n", ret);
-		return ret;
+	/*
+	 * With firmware-managed resources the controller can only be reset
+	 * while its power domain is voted on. This takes the votes whatever
+	 * state firmware or the bootloader left.
+	 */
+	if (qcom->fw_managed) {
+		ret = dwc3_qcom_resources_enable(qcom);
+		if (ret)
+			return ret;
 	}
 
-	usleep_range(10, 1000);
+	ret = dwc3_qcom_reset(qcom);
+	if (ret)
+		goto reset_fail;
 
-	ret = reset_control_deassert(qcom->resets);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to deassert resets, err=%d\n", ret);
-		return ret;
+	if (!qcom->fw_managed) {
+		ret = dwc3_qcom_resources_enable(qcom);
+		if (ret)
+			return ret;
 	}
 
-	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
-	if (ret < 0)
-		return ret;
-
 	r = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (!r) {
 		ret = -EINVAL;
@@ -914,7 +1173,14 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 remove_core:
 	dwc3_core_remove(&qcom->dwc);
 clk_disable:
-	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
+	dwc3_qcom_resources_disable(qcom, false);
+
+	return ret;
+
+reset_fail:
+	/* Only the firmware-managed votes were taken before the reset */
+	if (qcom->fw_managed)
+		dwc3_qcom_resources_disable(qcom, false);
 
 	return ret;
 }
@@ -923,15 +1189,43 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 {
 	struct dwc3 *dwc = platform_get_drvdata(pdev);
 	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
+	bool held;
+	int ret;
 
-	if (pm_runtime_resume_and_get(qcom->dev) < 0)
-		return;
+	held = pm_runtime_resume_and_get(qcom->dev) >= 0;
+	if (!held) {
+		if (!qcom->fw_managed)
+			return;
+
+		/*
+		 * Bring the domains back up by hand and tear down anyway,
+		 * rather than leave the children registered with the
+		 * controller powered off.
+		 */
+		scoped_guard(mutex, &qcom->pm_lock) {
+			ret = dwc3_qcom_domains_get(qcom);
+			if (!ret && qcom->state_lost) {
+				/* Finish the reset a failed system resume left undone */
+				ret = dwc3_qcom_reset(qcom);
+				if (!ret) {
+					qcom->state_lost = false;
+					qcom->is_suspended = false;
+				}
+			}
+			if (ret) {
+				dwc3_qcom_resources_disable(qcom, false);
+				return;
+			}
+		}
+	}
 
 	dwc3_core_remove(&qcom->dwc);
-	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
+	scoped_guard(mutex, &qcom->pm_lock)
+		dwc3_qcom_resources_disable(qcom, false);
 	dwc3_qcom_interconnect_exit(qcom);
 
-	pm_runtime_put_noidle(qcom->dev);
+	if (held)
+		pm_runtime_put_noidle(qcom->dev);
 }
 
 static int dwc3_qcom_pm_suspend(struct device *dev)
@@ -944,13 +1238,13 @@ static int dwc3_qcom_pm_suspend(struct device *dev)
 	if (ret)
 		return ret;
 
-	ret = dwc3_qcom_suspend(qcom, PMSG_SUSPEND);
-	if (ret)
-		return ret;
-
-	qcom->pm_suspended = true;
+	/*
+	 * Tell the wakeup IRQ handler to leave the runtime resume to system
+	 * resume before the domains are voted off.
+	 */
+	WRITE_ONCE(qcom->pm_suspended, true);
 
-	return 0;
+	return dwc3_qcom_suspend(qcom, PMSG_SUSPEND);
 }
 
 static int dwc3_qcom_pm_resume(struct device *dev)
@@ -963,13 +1257,9 @@ static int dwc3_qcom_pm_resume(struct device *dev)
 	if (ret)
 		return ret;
 
-	qcom->pm_suspended = false;
-
-	ret = dwc3_pm_resume(&qcom->dwc);
-	if (ret)
-		return ret;
+	WRITE_ONCE(qcom->pm_suspended, false);
 
-	return 0;
+	return dwc3_pm_resume(&qcom->dwc);
 }
 
 static void dwc3_qcom_complete(struct device *dev)
@@ -1044,6 +1334,10 @@ static const struct dev_pm_ops dwc3_qcom_dev_pm_ops = {
 };
 
 static const struct of_device_id dwc3_qcom_of_match[] = {
+	{
+		.compatible	= "qcom,sa8255p-dwc3",
+		.data		= &sa8255p_dwc3_qcom_priv_data,
+	},
 	{ .compatible = "qcom,snps-dwc3" },
 	{ }
 };
-- 
2.34.1

