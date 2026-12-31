Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728854;
	b=Ydk1vYfI9fMtnxuRC+GbLwewP5NNvUS10IKgijs82hW5R3G09n3GdJc//8wV6T/m80VM
	 mUXoBxZUUQb0O0ytTo8h2n0Wg+OSwG/DcgVb4kG+6sBT0boi8yDDu7MR8cjvMAaaXn+D/
	 2mea0x2ziivtbH4/1RACGOCYAIbqlu9L/aja9Hv3QUMcPHfOFIqbAwnZE7FK7LbPLTVOQ
	 6Lez5BbZkVCBW7m1PHUh8KABGdf53rP8GaZ9yb2H/PrMPNfr0gjrRkKg3hGgh9rPqltIt
	 8hr0dOnjkZHCq2YF6MX6RltSiczAeliCwRKTkp0Pt/UyYpbwxVR2k2I2mN4lZTS5xog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=;
	b=pDcOHwFd64bZCN9c7uNKXR3XXrxLhw/rrN/5nPB6J+oweJosc1RAjf0zbfqwVgReT+E3
	 Fs+NrjTlXZgWodksYd9W/ibet+6YbnXMoTU3GUX9p2OBGQCSxr7J8C0kBhZBmf81L5KDk
	 zjTR4APqU/ufVSgxNYsroMQovewFo1AYINGHy/77jMn8ySQINEFfsyPxU2r28WKaIvbpq
	 6WParWzUdvX8cTFJ2l4KJbUEgxSPxTXAlOAbx17ObtDLK935Ca0HxogukvhbMQ/Rr8AZA
	 nJfgqksaq8REJuUTWVzV/Istk609/wtO3HvZ2kiH07RNdakotXngUFojKE/f8vpnFSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RANadh1V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HE7JIpVc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3A4606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RANadh1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HE7JIpVc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgS8F1996076
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=; b=RANadh1VVoVM5eIM
	8fTd/2tevbmWKQiphdopZ+sF5AqWaJzeG0FmnP1x4IOXzEmty7+xenQca0A0RqhV
	MY7GFsBiYnc11V5dL2L2LZ5/5M9j/U6n/YUcyhDT/z0o4osJXtBYepthdznNetZO
	HC6Rfp0ZLingOGB4HPUc88t6NWQWCzlWkTgo6J3WNTyVbD+1MNo1KaZ8R9rxmOGo
	A9f3ESwThOnQJJs/hN+UaqNfpLIy+kabUpgMDrL6Hj79IHGpqhk+ycrcxmVeQj/4
	NVnezpUGmj4sBCk8DmQmRa8HzjoQHDPzaTLmPVU5rj/NnhhCENsXjFworu4m6c3F
	QxBuqQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3b4j8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so1291859985a.3
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 06:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728852; x=1799333652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=;
        b=HE7JIpVcyNr3ApG9uxV4EvI/6qxzRtxEYFKChwpFEjnUlxkgq1Am4tFWvlgKJbIuFT
         LuHG/7JH19R8seb1Z0KINICZ/9Vadr5C5Enjr3YZI9j8TZIGUZUfAq8ndTPzr02XkPWF
         u9hg8tjsQpA5F0U0jJuezPi4yooAiCzfJuPKAlrI1ysPAvfdw/yoo4DmKoQGUTyfmlUj
         SXAhkHT0e3PPMAaWFTyGvWdbdFYmHgl2FRbvPODGdp1vYIe5H64WeBctmxwWGvRUOMaY
         44FKFx5DKgRFc2lp5xZEMsZXH2xwr/YuDpJZLy98g72tAnJWa3jjrk268gJaTmq25hUk
         QtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728852; x=1799333652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZRwu8nIyHftfdB4VpoSyin/IivMC7pF4wKIhO9wfQs=;
        b=RvCMUajHfIstv5ePHyedlxoHNN2X56UKmPxiJ+5uDiuWj8bv167OC7Yd5hnnBx3VLg
         rhEinBLaZpXMQoeCKiTEGYs8wWBwt5vJrOld8a3wN6Zp7QhkCSFhMgtcoG47gE1eIKOe
         3UsHUMXhjBYIHoxKqWyLiiQ6ehMjglln8ojfyHr76LPlffBQG8Wqymqq2AYPEZXXNtXp
         N6pYxXXdNmgy7y87eI0hHW9m0fAjpTXqEZm8xQhZvn6hc2H3pExFsDC6C7EBSYttjfJ6
         aFuUnPtsQvDMafqRCbsxzpwvxsuJjWUbMHA/vlwDO6Q061Jwg7L+GB6dw37SOA7U2i0I
         QAsA==
X-Gm-Message-State: AB4q+uHh4TFlvvugB8TEnAUQUBh/fHOOBYoxtXk0I6jCUfPkrpiA81Bk
	IICBl/jmYqFFbeaqyVxJBKm/CIPKOgCdBdCM0uBlQJ9QY4u1MKUCU+4+GTudx9eo29yJjg3yAEU
	lohMx5uAOGXqFPxFwKlSSRFmt5v3cl/H42nZiWn/QWNsjN/YLDcVvUJPYpHVlcbS32fgXGCjWR9
	tK
X-Gm-Gg: AZFdTZdTy1ee73+p3rlhyt4aGMgpHWvcwGz7GnDbVp0a9usmLY4boZQQ3PjyYHZYZXi
	CV1Gi9uHexUzC3yoDFPuSoKRmEt3BgJ8lQAK1EHFN81rFfEOqEDRELv+6Rne11wBW9ch2NvQ35L
	ZOoNn6xxwq96mrEkfRkyMCPGXTB7q3vVrV1uPo5K73hMA5STxJYKosgz94SOPU/nv/CJO/kHWZ1
	/zoMYYh03oCWQb9ghBQIQVHFW0ot/Ktf4j6p6apeTMTLUCL5fBPQLWkFBaHSs8u+VOR//3r8DYg
	ZyXw6hzxp9rxMlZusa4gvlC92gfvIeakmMlsrw5UDmzoVhEB5LiqmPHHFuCFDI+CCCgDChVR8kX
	KmBJSU8Lo98Lh/cnGmPxEbnki4Hku/yDHJkbHRzxe+tGtDTAzqk0g3iryYPqigj71weJfZIFHi1
	3r7JGoYZrfM/agyTRf0YfcJ6jlV4G84qlkH2YHYQbpyigo81ZVd187B4qXIo6w6pCrL0t+xyDN
X-Received: by 2002:a05:620a:448c:b0:94e:160d:f5c with SMTP id af79cd13be357-9562d656553mr5371523985a.77.1798728852366;
        Thu, 31 Dec 2026 06:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:448c:b0:94e:160d:f5c with SMTP id af79cd13be357-9562d656553mr5371520285a.77.1798728851888;
        Thu, 31 Dec 2026 06:54:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:54 +0200
Subject: [PATCH v3 4/4] usb: chipidea: host: calibrate the PHY after
 starting the host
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-4-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3075;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=c36WBLioyxU3dZt3lEqWeaJ8FRtacyxEIhh3wERNKdg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyIuAdDLIhYiWr89jf4pGXjo08uh3D2yvpBe
 JYBpXY6kwCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZsiAAKCRCLPIo+Aiko
 1dhaB/4sgiB1jTMa4PzR1QtgTW9nEilooAzslmBqEwucaoUtcRKPrHL2lO1NWqf6YE4OHo373OS
 Z0CC5itEDcbvH7F/hnjeNfePp2ILIOUdYZfb/jUjTHdaFVIZ6Qc7pbgN7z0lz5ml1dPqcj+/NQ8
 irpPEG20Jl91hibkh2w5BfPP9/xmXLguYaPHLy3Nl3cDr0d7cBGtjeqWlOlAp8feFDFM/X1pJ3R
 deRTknlotDyywmx+6HhOswId7cHGHLnc1hlVrj/TdntzaoNjMfcod62t+zVRwXuvAB9XayuCMKb
 OQwUw8iehIW8Mrhl4Jrht6wi0w2rDDeeFuBIDtkXhqJJloRM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b366c95 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EyNmPO6x0ndnF80bqTEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXxQjefy5ifJDb
 3vSH55LnKJF8hGy8PO9eibyoXd97QYEoSgcWjPHAUaFsNjdNAm9ZrQ2qxycOcZoehfrWJZQkZ7B
 ByVfvIM43TfAM4MSouQ9eVC+fCuEgd0=
X-Proofpoint-ORIG-GUID: g1-Puafwwbfney6JQTjStSCCYxIUF6Bp
X-Proofpoint-GUID: g1-Puafwwbfney6JQTjStSCCYxIUF6Bp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX5jGsKJNK1IL4
 NVgdCxrbIhkJljRmJkUYDXdFYrJOzfmuS7xhiVbbJiNnYDJM1GoLwQMIlesT4oUqpelyAFvM+fA
 UFta7J1Nk/1ZDmMgIaPHdJ3Xppd1WPYQG2mHYNwzEAPl0RnLFS/fwIof8DyDjqmboBYrYZmB57b
 U96Y/Is1X9c962W9YN4NAaFKutvCYrO1yxv7oRs4hvYFodcrc9WjA5ztn5z84EAALdHsroJPsQi
 AzpG6Il7lh18ILwn3sBZuFJEHozcHp38DeZZXh/7D2lSYHhDDWPKewmJB74QF88a5Wi60hq53t6
 XY3320t39WUyoiL4yfYNA7nyn6WjaClB/AmUmF4YBApde5lxlvXFnfl8ZPf0D/77NeQmC2jXoIF
 hZG8ueadmd4hkxAc4zjU0BNu64/8D5p8ItfE84R3UaY2/FY3DafbaNjzuHnkA0vr1djGzKUbjKY
 6SFn0Naurl1Opl7mUjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

Some PHYs need a final programming step after the host controller is
up: the Qualcomm HSIC PHY latches the device connect at the moment
HSIC mode is engaged, so that write must happen with the root port
already running, or an already-connected HSIC device (the strobe/data
lines have no hotplug) is never seen. The generic PHY framework
provides phy_calibrate() for exactly this kind of post-init fixup, and
the USB HCD core calls it for the root hub PHYs it manages. The
chipidea host manages its PHY itself (skip_phy_initialization), so the
PHY is never calibrated, leaving no place for such PHY work.

Call phy_calibrate() once the HCD has been added. As usb_add_hcd() does
for the root hub PHYs, treat a calibration failure as fatal and remove
the HCD again. PHYs without a calibrate op are unaffected.

The calibration is not repeated after the controller has lost power in
system suspend: calibrating again does not bring back an HSIC device,
which signals its connect only when it comes out of reset. Resume
support is left for the system and runtime PM support of the glue.

Acked-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/chipidea/host.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
index 3862aebccb23..840c0ce6e9c4 100644
--- a/drivers/usb/chipidea/host.c
+++ b/drivers/usb/chipidea/host.c
@@ -15,6 +15,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/string_choices.h>
 #include <linux/pinctrl/consumer.h>
+#include <linux/phy/phy.h>
 
 #include "../host/ehci.h"
 
@@ -122,6 +123,7 @@ static int host_start(struct ci_hdrc *ci)
 	struct usb_hcd *hcd;
 	struct ehci_hcd *ehci;
 	struct ehci_ci_priv *priv;
+	struct usb_otg *otg = &ci->otg;
 	int ret;
 
 	if (usb_disabled())
@@ -180,21 +182,26 @@ static int host_start(struct ci_hdrc *ci)
 	if (ret) {
 		ci->hcd = NULL;
 		goto disable_reg;
-	} else {
-		struct usb_otg *otg = &ci->otg;
+	}
 
-		if (ci_otg_is_fsm_mode(ci)) {
-			otg->host = &hcd->self;
-			hcd->self.otg_port = 1;
-		}
+	ret = phy_calibrate(ci->phy);
+	if (ret) {
+		dev_err(ci->dev, "failed to calibrate the PHY: %d\n", ret);
+		usb_remove_hcd(hcd);
+		ci->hcd = NULL;
+		goto disable_reg;
+	}
 
-		if (ci->platdata->notify_event &&
-			(ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
-			ci->platdata->notify_event
-				(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
+	if (ci_otg_is_fsm_mode(ci)) {
+		otg->host = &hcd->self;
+		hcd->self.otg_port = 1;
 	}
 
-	return ret;
+	if (ci->platdata->notify_event &&
+	    (ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
+		ci->platdata->notify_event(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
+
+	return 0;
 
 disable_reg:
 	if (ci->platdata->reg_vbus && !ci_otg_is_fsm_mode(ci) &&

-- 
2.47.3

