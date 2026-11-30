Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060498;
	b=gsPQ8y/G0BJyv+aUhsu0mt46qj4OggiF0g5V+9pD8LEI0ef1Q4PCphAXiwb8q3Sm4j+c
	 JcJKe3BTcURM2ypH+LYTsdzjXxFPehxD2uDkVD+TXaVyIrVCreIugWn0NW+RxbS/inCF2
	 cKMZzsAIGS36Rek6GT5RW9S0G579fg5+uZxt5JawNIHh2sDjnynmwUzxb1BVqjnLdLU0s
	 9D8Gh50H7DHYYADNQQf27xiYK76MksCakqGHo3JYba1aP7X4nqmS9Mp790R1zDFMuKfrP
	 9ou+2S8GEJRMMjVr9+zoPZOTuLHxDAH8rgDpK8anlIJ0iYHZGuGLn5zCX2jUeoZuVdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=;
	b=RS+hNJg7ZIlFjqn7AU724K6yLAV8Y8yPwvh6xVc7sgZS1XbarmbESRuXbML+FdYW8REd
	 qE1huORPA4uX3wP1+m1RLqjhdS94EwzGMrvXHF/fIVeRDpn0vniXVwUIwANCDsT1FPBFh
	 p1HtACeoJ9QWdBdBhJKWgO8sUknK6BA3UF1AC7CzOebdQT5uciUZhBrU/SJZHDtr2lHJ0
	 BmDAURhQDAzaqYqubpQUPp+43mEtPNZ907Dys8I9ShCGt81zgzDIBV6c0i2AKCxg2HGQC
	 pNrL3AxY4BHiGlPwdgCzEsk69aVjEik/Ys2YbtbcnHFSluLsHho3jpDeVosL4WmIknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pevcoRCm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Mi/4Gcdd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDC9606A331
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 17:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDC9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pevcoRCm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mi/4Gcdd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjunp1406635
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 17:41:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=; b=pevcoRCm/oaD26ZI
	8ZlHKI42RBTSAC2L4mpqCgCzeZmUXjH3oSg17dA71F5Y2sJ483z5uJWxwHQixC1D
	iaLoFoduEorwSNBIC3FeCw+K+bAcnAXwoBj5pTC7jZzwGsorfM57rOTdZ3LyUa74
	lVUasIf9vpDdUs9onjTRQK4Pf50u/fjjdty5NloXZOvjD0ThTaZq3rxn/Aj+xssR
	1TpETgl4SqYCL9ivXHfOSwn8y6pYBCzqwuobMsp5JPWvlnjScEJhJ6Dt2xZWHrKE
	L6HNPTtalhDV7rhVzExxbaw+NMdJvXMCuFrUzmPPb8CBe3uV4+0cRZ28oYg9vgw0
	0PGNEg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjh3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 17:41:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so13913250eec.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 09:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796060496; x=1796665296; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=;
        b=Mi/4GcddLpwB3zCgsVFoo3iSNAlNj3PIyXOL3VYoKlAM0V6DCaJebqeau00NbYi/5x
         oC3bdxo9NQLOGcrkdf8DWbGqKmbdnWwaJ5ewEP6kOSqSzrUbkOF6s55vzwHV//EZG7mr
         mJc5IuTS3dhw+DUhpOv1CV58p2ZnEfuRjQsp/VriQFEDGXYW5ZFtxUt7Gru6XoN9E+ha
         ZCDMPFgAAcsUNLG8de4i8rXelLwSy3VkWaeFuMb0M3wz+t9KaHpJRZpgngykLJVtlEIf
         zsOcKcIOVqdK7bpW8RacWNk5u3bb7Wl3ZnYagCIjZQWHh4dl1YGL6tne9hcsVxPMCK1k
         KBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060496; x=1796665296;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmfdtYZVkQo1vy7OjUNJCXoR9KPx1MgN1bXEEVj2OBM=;
        b=scay83T8hi6qnqCiprrQO5x7wXX4nu2CdjRbwCnnFIjHrhj3HvcoEFcscYG5mNk6MA
         AitPFTl3OvtKXIhaXrHNjXzHKzVauwnHeD7XeH6sIxkdDF4WUqy745UM2gEhGZLh3uYJ
         0scyucDpAqf1r5JYagCye/uBcf+0gZusKLfd43hYxwwPwtrOYRNHMJv+GqzN/lI02Xnb
         7tC8qNytYfdFO90aiGs4qy+gl8fkJUCk+5rJRfsF/z6qnpkD6LHj++arRmSAAW8IJMKS
         osbjgUitqXyXYVwSaI9H8vFOhw9wuU2WsS8SF+78U1RiSdqdj2Pt77LRK+LZyVjcPGXw
         4u8w==
X-Forwarded-Encrypted: i=1; AL+hErE6XNM69FQTZbJ7A6/yfqIN8JVlE9llPpaLpDkwpQOyL+uWIBo0+HuzUefiSIbAPKsil1BCKVbaiG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xtwqdWTpwg6QsBEnp7SlqyathCUeLUNsewRWb5fjiey23HsN3
	Xv9WuUQ5XAp3BGX3HjOFIoi/zwT6i8UnbEmvzVfV6KkFiSsY+0/Cm6l+4mP/SUJipdbTf/KNipU
	tVFk9KKQgcY80QhIVODcHVzHEQEtK7jpfaQEeebd+B9AE5e6G8Pz30paVbDimrJ0=
X-Gm-Gg: AZFdTZcIoObOauXqXhF15r5dhHoBjQ5h5QkIjNs1U19YtYHrZFBiSboeCOosGPSUUwO
	jUiuhX2zlDB6YbHjgiyO11hpibWYfXqXjdeWGamNdcGHG7lczEYP+INpBTubYYqx/mlPVZDYJ+V
	8hkmoNeQ1De/wugTlWWOQIa7i11Wft10PKUgR7NVEebbU5dOyIf7013tnwc2p8rtajaow3BG8vH
	hA8Ht0HxoHRe3TI5aU6fRQzr3jrZynm3PyNFA5ATBEpk+Ljkncyf/LWVA/7JKb3BPHTJitDhgza
	NVBg7xLaD3ve+MWQ7g3MsTV1uydAzAyniQcyKPCO3QZqDN/YkRU0tI4Zi0IVvr1CQlkfmdLvGAw
	s4Zz4ykPkK3c0uu0abEMqDf/H3VTQUn5/xmB9To2kuiOOcUVpM2rYpapdB2rK6aY7ysKT4D1uoA
	ht45xBbJcigzX7PwKisdKFd1UC8VF1bwjfYmr6axCTxr8=
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr29800723eec.4.1796060496139;
        Mon, 30 Nov 2026 09:41:36 -0800 (PST)
X-Received: by 2002:a05:7301:909:b0:386:a3fe:44f3 with SMTP id 5a478bee46e88-386a3fe48d9mr29800695eec.4.1796060495596;
        Mon, 30 Nov 2026 09:41:35 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm124156668eec.10.2026.11.30.09.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:35 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:11:13 +0530
Subject: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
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
Message-Id: <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
In-Reply-To: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060483; l=5084;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=+ZLIzWqr3mrI5H8/1DelxQFkUcdhbhTex9DV2fHySn8=;
 b=q9/JaYSw2QEewZv10h9Q5jum9O92lCRvUBWmjx0Uav8FhPwCxz5yFlaKWqfJyY554rvArGFcf
 /rphqLPMHYMAtQDJZRkbjzaXZ9Ivj7RvD8WYrxOPjqCYt2mBnz4oiVN
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX2j8PpVxI0Swn
 wbnayzFy5LPbqtgbXU6QQ2//3LUVO+ZkidPrZcaxIcFaBpNOJoAXn7yDs8LORg1CYU++C7QpZmJ
 gVFs+E+cuPva/IvkIKkoOa77qHFpgnysnGVPYnj9PsNkGd4Ds3peET4lctK3gE8w5XTecK1GDYX
 SFaTbO4vYvKimYxXqD9GoeEAFtvQHoLGHsE++y3hzwYvBCxdMG4QkkN7x8Uu2Tn7cEIRgemI0QO
 6qDO2jmtSLJ7BFSR1R5i+Y9DJcQO3R8IdoHKKlqpcRlxr4QGFX9cpFk1nUlXZR+cY3tqkn0eRTv
 0Vbfn8hdi5PMhZ0DPFl4rDj2raxghXfclr7mwCag2KRV+DvJu5xpHV+8kIDmJqHDdJ9XtqYWSsJ
 uxxbx3bFZe4JByE2hWxUrD/GRqIUjkiuSa0epmsvP9LSmVwOKMufpGAWEsH+d5NP0civSv+Dbmx
 fiHFuYg3ylOY4Bz8/dA==
X-Proofpoint-ORIG-GUID: G242HUZTj-xH0zIKcYGvSvNpPMrwWKnD
X-Proofpoint-GUID: G242HUZTj-xH0zIKcYGvSvNpPMrwWKnD
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0db550 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=jhdR3lXfd8M1jgZkkRsA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX9xTtjR2CmA6N
 bx4ZH5KR5YbcDiC3lt0DdW2uLBIxYf8FCTNFn4R/+jS4e3Kvytv4r7pVpH7kofXLMvZigjGtdSD
 LoJV88Tq5Ohax6hFwLASCm3BjMuE7A4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

In host mode the actual transfer speed is not known at probe time. The
DDR interconnect bandwidth has historically been voted at the maximum
(SuperSpeed) value unconditionally, wasting power when only a
Full/High-Speed device is attached.

Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
devices directly attached to the DWC3 root hub.  On addition, inspect
all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
bandwidth. On removal, drop the vote back to the idle/unknown level.

The notifier is registered when the role transitions to host (or already
is host at probe) and unregistered when the role leaves host or the
device is removed.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 88 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 52ec7a0709ef..fdec21b30420 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -21,6 +21,9 @@
 #include <linux/usb.h>
 #include "core.h"
 #include "glue.h"
+#include "../host/xhci.h"
+#include "../host/xhci-port.h"
+#include "../host/xhci-caps.h"
 
 /* USB QSCRATCH Hardware registers */
 #define QSCRATCH_HS_PHY_CTRL			0x10
@@ -86,6 +89,7 @@ struct dwc3_qcom {
 
 	enum usb_role		current_role;
 	bool			has_eusb2_phy;
+	struct notifier_block	host_nb;
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -597,6 +601,74 @@ static int dwc3_qcom_setup_irq(struct dwc3_qcom *qcom, struct platform_device *p
 	return 0;
 }
 
+static bool dwc3_qcom_is_ss_rhport_connected(struct dwc3_qcom *qcom)
+{
+	struct dwc3 *dwc = &qcom->dwc;
+	struct xhci_hcd *xhci;
+	struct usb_hcd *hcd;
+	unsigned int i;
+	u32 portsc;
+
+	if (!dwc->xhci)
+		return false;
+
+	hcd = platform_get_drvdata(dwc->xhci);
+	xhci = hcd_to_xhci(hcd);
+
+	for (i = 0; i < xhci->usb3_rhub.num_ports; i++) {
+		portsc = xhci_portsc_readl(xhci->usb3_rhub.ports[i]);
+		if ((portsc & PORT_CONNECT) && DEV_SUPERSPEED_ANY(portsc))
+			return true;
+	}
+
+	return false;
+}
+
+static int dwc3_qcom_host_notifier(struct notifier_block *nb,
+				   unsigned long event, void *ptr)
+{
+	struct dwc3_qcom *qcom = container_of(nb, struct dwc3_qcom, host_nb);
+	struct dwc3 *dwc = &qcom->dwc;
+	struct usb_device *udev = ptr;
+	struct usb_bus *ubus = ptr;
+
+	if (!dwc || !dwc->xhci)
+		return NOTIFY_DONE;
+
+	if (event == USB_DEVICE_ADD || event == USB_DEVICE_REMOVE)
+		ubus = udev->bus;
+
+	if (strcmp(dev_name(ubus->sysdev), dev_name(dwc->sysdev)) != 0)
+		return NOTIFY_DONE;
+
+	if (event != USB_DEVICE_ADD && event != USB_DEVICE_REMOVE)
+		return NOTIFY_DONE;
+
+	/*
+	 * For direct-attach devices, new udev is direct child of root hub
+	 * i.e. dwc -> xhci -> root_hub -> udev
+	 * root_hub's udev->parent==NULL, so traverse struct device hierarchy
+	 */
+	if (udev->parent && !udev->parent->parent &&
+			udev->dev.parent->parent == &dwc->xhci->dev) {
+		if (event == USB_DEVICE_ADD) {
+			if (!dwc3_qcom_is_ss_rhport_connected(qcom)) {
+				dwc3_qcom_interconnect_set_ddr_bw(qcom,
+							USB_SPEED_HIGH);
+
+			} else {
+				dwc3_qcom_interconnect_set_ddr_bw(qcom,
+							USB_SPEED_SUPER);
+			}
+		} else {
+			dwc3_qcom_interconnect_set_ddr_bw(qcom,
+						USB_SPEED_UNKNOWN);
+		}
+	}
+
+	return NOTIFY_DONE;
+}
+
 static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_role)
 {
 	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
@@ -617,6 +689,13 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 	pm_runtime_mark_last_busy(qcom->dev);
 	pm_runtime_put_sync(qcom->dev);
 
+	if (next_role == USB_ROLE_HOST) {
+		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
+		usb_register_notify(&qcom->host_nb);
+	} else if (qcom->current_role == USB_ROLE_HOST) {
+		usb_unregister_notify(&qcom->host_nb);
+	}
+
 	/*
 	 * Current role changes via usb_role_switch_set_role callback protected
 	 * internally by mutex lock.
@@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
-	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
+	if (qcom->current_role == USB_ROLE_HOST) {
+		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
+		usb_register_notify(&qcom->host_nb);
+	}
 
+	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 	qcom->dwc.dev = dev;
 	probe_data.dwc = &qcom->dwc;
 	probe_data.res = &res;
@@ -789,6 +872,9 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 	if (pm_runtime_resume_and_get(qcom->dev) < 0)
 		return;
 
+	if (qcom->current_role == USB_ROLE_HOST)
+		usb_unregister_notify(&qcom->host_nb);
+
 	dwc3_core_remove(&qcom->dwc);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 	dwc3_qcom_interconnect_exit(qcom);

-- 
2.34.1

