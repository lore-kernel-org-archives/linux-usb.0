Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618510;
	b=kY2DLMNSoqYt0dSgwUz+vxlaFkUzumvkams6L0b5QN6SxB7PpPIz7zQm3vLENRGk0zbb
	 wPUcT0qV2QhPtznlUc70t0BjVQJlP6ZXIaSMEGvuvBFLSN33Wp2QjGNMFJSv/O+qJCgiR
	 5p/MGMKt8jwGV+9XBgcr0OoyO/PGqwIm71YwJarD3+8SiveCZnHMoQnX2qUN8TwigwK/3
	 cGZ1X+Tchr7V8oI8VWdb8lhcdFa/1ZTpMyyeSnV806fh8d8aSd/wL6T0H+gnXsGAEzg0b
	 RP1ui7jUnvejNMzds7WOdc2t7G59qsOiYonzKpA6P6HoklmVUqwBt52dna+8sLjYP+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
	b=Hu4k7m5fLjTxl9kN8YQE6Y45mzYGeZMg6ObBvO2gmAVARiVrim2PhQ9HPT6PYokn/Iya
	 KHGbfxPgtf7soWXcWzFPcdpyYLKdMnQw8rc3S+Xpegh0Ad8vVh06PUwuit75Yy6EI64Kx
	 U9UgCRPYa7qywkab3Kqf2Xa9+hr1Q6ZVE+GI+4M0GnxBxh8Qa7TkHpOw6SskOGh5w/Txc
	 p7xguww38qU6d8zqaSp1DMFa8A/LXIq9g7tet77Q/pCF4io2XvgYa9tp7y/yqRf6qx7rR
	 jcXESi0PhM0uxtx0YUYlNsfDS7GEAwA2QJlgYgFZueA2Jx84c3E9LdMuD0cjkl6VlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8735260A6F52
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 04:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8735260A6F52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746cSA4167369
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 04:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E+PT0ra8WyF
	aLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=; b=nYEiDdS5jgDQz2gmkVa94TUW1qY
	u5l4lyYLbRCyORk8V+WcGeew78YwwfgkypQNMEG56OsFgIofUsky7wksH1LGJSLQ
	8uI0B4axrJvFLXcgi7GmT51r5TSNZjLv7CTETyjv9b5bekn5gf4KP1c9+GXDZzff
	MyIzaA1s7s/FSLx4rAnYXUUXtPRtMyvAPSJYyNZhiNFxAbzkUVhKVOYjIJFRovCB
	y61xKzGC+lGMo26dWJBZSSXynse4ReHgvOGzjN2eufvVeWa1jlSPEVWyg1j6Gs5C
	VpHwSwtufN+CrPuotFxBaoT379YOqIa3gNziApWv50DKWSXud69LrqUj0ag==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5ekx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 04:41:48 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8255327a28fso3819037a34.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618508; x=1797223308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=JN8sR7xU5YJUbGiBTe+In/cqCu+Rx/oNoxowmCgj/+SWHwPnvT8TIrBr5erlUcTdl/
         kOvi3EMAggkpHuWx0qR+s3IWptU0SXh3tJy1kmaIjlG7hctMiTwz3LI928snvZu4pl1p
         xPf+TX72ACEemJCEo51X5tRokFOzFjBFhjTExVuFZkrhRbDZhAQY4Uefu6ymN9Daafq4
         g4yv2P7RTkehsQkVSbx/ciik3eYKzS+WrUssNDRcUPKG88HjxwKZo7B+52cMq05TMIh9
         iLyZazB/uhsPJZsAiPEUqYlBbOyDLlif4yQVwFxIsJx9toQ4b2acjQGC6UP9TVIYjil3
         NPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618508; x=1797223308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=y0r/vLLokAqWJDSU5BwcZe1DOYbsHlcuNRmJ6JKxNOwn7UPdVmGU4hL6x3CSIywKRS
         rpVLeWCVS+EbqAuMAbpIWJduWCG046U8BAvXsiKZPnP8GVXhILjelKHnJHjDlSmegNG8
         Sdx5kGHl7933Yk9unmB0ltoUBy4QLw27jqWS7yDYkHHFDmmNLy9U2J9Z5QHN31OYBEej
         wdR7gKnZgUO3R3yfmsqOF/uEdq+Y+gpKRHKmDVSfcOQk88I73cJYyOTMC1qqwLpsbitj
         MW96xi2aGjPKXZ+724UQxwgZS+hksuCs6PmnNrvc8ROjefdDSfsEwRE0AWtOTgLkSj9J
         CcKA==
X-Forwarded-Encrypted: i=1; AL+hErHg90X1kLpIam/K+27Rheti1051QH0Fl8cDOGvWUqEFgYePAGCob7yO4uWLLaJJrQ2D2Zpr0+V8nhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dNfu/PoByAVPRg2VS+0961QpPteaahlfizXlAgC0kZd8ae82w
	lFrHWxaAAZdqd3d3Ry4xciMReUY/tAzBtiY4SccnvGuGNeHD4g1XY2bPW1z4/lJ5liLLE+52jCh
	TkG3i69kXu3+m3WcwZhqcAomGSo+YNNQDZHvacb1KmOjzoKbmqBsjbw+qGw1IFhI=
X-Gm-Gg: AZFdTZc1QxVXl8VvPZXAXJ0AH3AudocrCKBan9L+g37uHNuWXxKaK3+nsq8FVKvaouB
	eL+nsHJVia+l5lFDpui9bYcLcVO0Oel9woRK0lQusO5No15GVK1GzByFwhw675Fl7CYjwaSxl8U
	latDnjkurhURUJ8Tp1vej+ZzZEZ+Hx3b/lGAYOVMqkpy+BdySiPGhzyTASI23vDlKtZoleohMLS
	PES2IUcX8/VXet80BcTVixKwj1AMokWJIJqdGW25fALmw5PT9PS3VBMkqIo0gLpoE+YUl6yyha3
	Z3lXVwdhqHYPV2CXBARMP7nzpLECBsJeXMVevK2HqMtXbPo+HBKX9yyAVpCn5Lr2nbYKON+RR3B
	6ieUcFFgcmJI8daTshPYAcB0qhhM4H0nYuTd8enQs0QRGEiOp6VJyJ3hQB0TR3miEgocxv9a/Xh
	7FkuRtD9ARzD4A5xpp4/gnGcrkl1Q=
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255727a34.15.1796618507794;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255712a34.15.1796618507374;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:46 -0800 (PST)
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
Subject: [PATCH v11 3/5] usb: misc: qcom_eud: improve enable_store API
Date: Sun,  6 Dec 2026 20:41:27 -0800
Message-Id: <20261207044129.1730979-4-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 0YkP34BNsGBw9VOhlh2wSIKPbd6MVKgO
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b16390c cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=iEam2xx7WbKG8qDqzoQA:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXyVbWOabYijZp
 gvDq1pXmDzfC0Ls/NGy1R6DK9BJO1jv/6llYw3WcHoe06oMfOykJpsIjCDH+dG4jOmhMLKSh+z+
 Z8xT5fkJ8gSMlVR1DBiu7apHkeKmgC/ZG+6K1IFtfiqWhYoxr2iKMNr9O0VgZGel4bO76SGGj5h
 B4e0PJcdpZ3YvlZOChs5EIC5cUITbMHpSg8rLzGnD2FQMqxOQPjFtfGauh6xohMGvAPTPnExxhB
 0M9YRfxrDSylCQkygunGdx3xr2S6NirKhQrvUFRliJ91tZVDD4d+M3R98KZ5FpCnC8o/g9MmZv/
 65uxwRf2pw5M6dstYnDRa37JoLRgFyZEPKfTElh/4zSjXi3AK4ydSDtYWPzaoTW0NAVagCrqyX7
 Er2gRIHxI+LB239bMfZTgqX8TwSi+KYIrldVC7lrnsz+ns1HHQJG8fn2cxR+KZvP++LoDbG6pCD
 Sg+BWHv0ONKXxJRZ4AQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX6cwMYDQIDrpb
 KrGtu6XV+LRI8Q9t247y2bXa3RkEgmTQDI7gfGsjpk+BNEDrza6kpwIUYcrzzqWQHEWEse9EzcN
 kqoFtsGXdPf1spumG3e8UB2JArM/IFQ=
X-Proofpoint-GUID: 0YkP34BNsGBw9VOhlh2wSIKPbd6MVKgO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

Currently enable_store() allows operations irrespective of the EUD state,
which can result in redundant operations. Avoid this by adding duplicate
state checks to skip requests when EUD is already in the desired state.
Additionally, improve error handling with explicit logging to provide
better feedback.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index b5334665ba33..9566e5373b9b 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -184,20 +184,27 @@ static ssize_t enable_store(struct device *dev,
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	/* Skip operation if already in desired state */
+	if (chip->enabled == enable)
+		return count;
+
 	if (enable) {
 		ret = enable_eud(chip);
-		if (!ret)
-			chip->enabled = enable;
-		else
-			disable_eud(chip);
-
+		if (ret) {
+			dev_err(chip->dev, "failed to enable eud\n");
+			return ret;
+		}
 	} else {
 		ret = disable_eud(chip);
-		if (!ret)
-			chip->enabled = false;
+		if (ret) {
+			dev_err(chip->dev, "failed to disable eud\n");
+			return ret;
+		}
 	}
 
-	return ret < 0 ? ret : count;
+	chip->enabled = enable;
+
+	return count;
 }
 
 static DEVICE_ATTR_RW(enable);
-- 
2.34.1

