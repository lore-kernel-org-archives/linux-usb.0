Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618514;
	b=ifKLPxpJ3PQ3UCojdlduRjTDIK7SlqPoCfke5dDPoCAaNOEyqJ6lpVcEek6YrMfchpOu
	 W1e8ChI6f00I++HEN8VPI5/D21ZkdGFdfHU2SHz64sgOlyyOgGFyZCr39GUYFBC3r92Pl
	 lcH/shhHgoSaD2WEW6NvsG2RaXH+ruP+4Io3u/ieYnxrKwyNynz/aFR7odxo+OkbojcOz
	 /LNWEJsoo7RoQWdEEqptm6b8Ec5y61YGrBmtNV5EqvLwI/QXoHPRa3bkRdBRXT+9GN+4l
	 5wy2nE9VGqD1IJzD5MZLVcyf6QrTdrUz2qMJi1BHGP4mxVbJrgNk4FNh8So1He6pB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
	b=tQmvk1WAmSDW1HPU/RSV6VnfP3RMXwAUCfyBk9dMRS/gXKxeKF0FhICqkOugkIIN8wxv
	 mMagyKOobVCVWs5liWtSkFmvLkuEZo8MH9/WrMKcwDkNfsH0dMtv/AliBjDBA88nvxHfs
	 fsaqFzNnyIFa+UW76SWCwTmlHBxvZzVUKNh7JuuIjmSEG/IF7sfsYywomvE1XZSD2oXHs
	 VxRUdC98UvZRlC0zV4mKfF2mohxriqr+Kv/lxsE6X4RrS7d++kX0smLUGelijMK1vR4HN
	 w9XUvLqDlFYv/B+YfBWvbL2wyDkaulNP/gMfEbgCLI+7N/obgEz3ioktdrn5tNoOckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B57E606BF92
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 04:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B57E606BF92
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rn2F4DLH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwaw3gl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746NFX2575163
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 04:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iTx4X/HU8pu
	6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=; b=Rn2F4DLHhryb0SjOGB6dojNGAtJ
	jgiRRmVzBse5CXUWc2zSFrflG1z5UepDVIBcXp6lt4GU9tHBZQLd6G9Q1UMb/xCo
	ocIHxeBMTYHy4KsXBRlv1tIFAlSQID+4M4qFQ4yXBQg3DnIsDMx2s5RF3IdQ+akd
	jQ7UGy4LQsGqzJCtPSP0dMCgS5TuHJ6uuPg5IJcJkfkNwYEG9L0yTlqRXYpQFbUI
	OMbsr8xJTO7ppkhLlpUoORXHQdGRKLcMX/KW8yvRFwaejZmz3oNJRRU4lhvC4GJJ
	H8CiSHg1HUxdrl5xzpEnTPyaISGCUN7GZMKFnOhSvwMxPwdehSBAC3Uqwxw==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc5hn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 04:41:53 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8615bdcc5cfso3547482a34.3
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 20:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618512; x=1797223312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=HQwaw3glIUxxwpeUcN7db8oNn7RskWGiyEvmwTp3cmrtwY+5t3D4TPI82JpuH5Lmfn
         oLB3lflRo0MkHZKlsvs0IlE0Cj6hTPyNl+V6QQ0hUEa/Uzvhy7iUxtK9YlVJwQh7pCkM
         YpsXD325aAD6hAGPImTzEPaelOoTgUyToIOChoJ/aE7knF8Fjrf/3j/4qQZmwQWbQUx7
         SvF+BJKWQqfUH4afbvEsW+2eZKXg9PVSEaq2JZ726EJJJLjFgP2/ORX/srVgaBJH56Xs
         NUp88Fnm+OvQBF3G+9YGSwMlExpkz7GaZMXgilLJv8Nm8t5G0VBrMrJYM7+duKrF1Lly
         yx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618512; x=1797223312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTx4X/HU8pu6y5igSP1nSf2aecfD1kDGPne8jt7x3sM=;
        b=I/c1yDGKVOT4Mju0VHxAmBUjt1RaIIVw9MWOM7RJLtx0e4ZybXvLcvk1WebRQOzJ87
         RnWM1e6wpbBoWfZdul+SjddI9iTG34HQwUt/Z2rr3wmyE4naFQ8KXKJlcJvzvlcy6SZY
         odoQdztRNgffTuWpCcRE9k04/hlcdxZiLF7TWTkLXgYAR6kwYRF83nTARvTyZYoRQWzM
         F6/CUMYgJK8JoLq3Isrebp6GMXOQ6qp4VtwfnES1kIkdm1xIzZQ42YtWe6LvXc1l50Ve
         f0n0yR5bAxUW/exQAUDWUu3/f69FyO0WhGWkK+hrAp+XozZzGYe+5yHzj9AE1dtRIVFU
         mVSw==
X-Forwarded-Encrypted: i=1; AL+hErGJUggc907P/pxFbPqfw7XqvZmIxy7oaw0QA1UUlLWfibOWQNwLu4Q/HW62/WSYqxtoT1bBvoXX2ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ycYj6ZXpXZSnMSntX9lFKWLepCyyV0xRCJNDRpIAAuZjGybwv
	jupZbAOCJYIqzZH+kiQhmZPCFFqjHJVDmCg/PAbyPZ+syvM/p7UxxKtIilxp01vuM5UnGm4UFPE
	n79oMGHOofrlKjOZ8LYPg14eBekMigD3w/O4v4C/IjAqH9Zz2WKkMspENvxyJdYo=
X-Gm-Gg: AZFdTZc2qr/x/DrY5z1LT6OcsUwf+GsGNiA1wf7pYBTDUKVDgBEZx9ncVsVdTQENmP8
	v6VEJ4d6esve0oUR9qOLFQ5wUsVPmAYumzDObIacHKDM0CaIxlZfMJfFsPI1ULRYL1VWzkVH8eI
	fgOoRoHnPez1Keu6BIl97yaoUDBDqMZFpUrljfFoD9BNt85m4/A+lrWuQKvP7YlJdxhDlvla8za
	bp1b2M87KM3FfF684pOk2LlmsOwtBXW5kKIXRuQLoSs6JgCVi/CjcNdTvJ1KswDKkJxbc9Wa8Tk
	2cUU6NaSKgVb/qS7NXgDJz6dN2yMmeymSuV912XxnbKbLV4GH6CW3fp0cGqa6gByy8lRb/4Wkv/
	Jd8rW2Dt/fkk+vpOVzWZkIKNwwa65QOFYfvCJegsDAoyYD+YAel1hmC/7e/tCriMgTT99zfhUlZ
	UB9/0mzZZPF6BSTmqHawFh15MJ1FM=
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575698a34.4.1796618512291;
        Sun, 06 Dec 2026 20:41:52 -0800 (PST)
X-Received: by 2002:a05:6830:449e:b0:806:ab05:c1dd with SMTP id 46e09a7af769-863f890b916mr9575684a34.4.1796618511873;
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:51 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 5/5] usb: misc: qcom_eud: fix virtual attach/detach event handling
Date: Sun,  6 Dec 2026 20:41:29 -0800
Message-Id: <20261207044129.1730979-6-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX/yLXiUN0+EMM
 B3y0xWLFzGSjli/5DEe9//frHzS97mQahj8TG1uE4Na3lESDFT1Bz9g9GxuxjOSCfUHX4kbWPqi
 Dzm7gg3whTAUlOFsgMGSERnwsuizsUs=
X-Proofpoint-ORIG-GUID: pOAKOTZmSgbFJVI9a1s8pXC0WwgiUJfU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXxyWtxWIz26vM
 tTt+JoAcWC093/YllUOLvWSFHya3ikAbdM2M+kmBSg4qYfWTx5y3Fqa6UJRCmNx1kir8pSznd79
 8ld/kxz6ekJ3q+AA7JOOBk6rZOyoRlscvQi39948Kgke0nXiziVacbcPmz2xVYgCWNmI0rZ3CkK
 k0Miicq86SVu4I8mVTZubqLjEqdklBLYt0hxxumVwamKgbty/wEQtr32YanepylOWISpG7J6NA7
 QVrqNfzDL+t1FTA4hTovmgtpSSCV9PG1qoalfSr/6Mb0A69DefTlv/WsPIDCRuIaDERaZPt0Ay+
 0SPuBd/p4umJBTEH8XpRD11CIzVzi4XBZvXYbP10LHXFq/ozY58kAKZ1KnxbVMSBjKlh/5Z2/Jc
 51NqG79gWBwKWJL6BN3Hb9Y0Lw7MCrCTiegu7ywjXgF/7yn0imfu7/1UkDfw8vx4fdrclI3aJpv
 1rRD6Z7clW9g76ljqkA==
X-Proofpoint-GUID: pOAKOTZmSgbFJVI9a1s8pXC0WwgiUJfU
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b163911 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=dOwNoGVJVf10FbPJOZQA:9 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD provides virtual USB attach/detach events to simulate cable
plug/unplug while maintaining the physical debug connection. However,
the current implementation incorrectly sets the USB role to HOST on
virtual detach, which doesn't represent the disconnected state.

Fix the virtual detach handling by setting the USB role to NONE
instead of HOST, correctly representing the disconnected state.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 2e2cf8b48464..b0aa55584fe9 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -333,10 +333,26 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	path = chip->paths[chip->port_idx];
 
 	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		/*
+		 * EUD virtual attach/detach event handling for low power debugging:
+		 *
+		 * When EUD is enabled in debug mode, the device remains physically
+		 * connected to the PC throughout the debug session, keeping the USB
+		 * controller active. This prevents testing of low power scenarios that
+		 * require USB disconnection.
+		 *
+		 * EUD solves this by providing virtual USB attach/detach events while
+		 * maintaining the physical connection. These events are triggered from
+		 * the Host PC via the enumerated EUD control interface and delivered
+		 * to the EUD driver as interrupts.
+		 *
+		 * These notifications are forwarded to the USB controller through role
+		 * switch framework.
+		 */
 		if (chip->usb_attached)
 			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
 		else
-			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_NONE);
 		if (ret)
 			dev_err(chip->dev, "failed to set role switch\n");
 	}
-- 
2.34.1

