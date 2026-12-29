Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570278;
	b=tTxatUnbDc7H6WacgbCwHiKMResWUuDHCA0BOQZHi0BWyh7l9do/D+OZbgE2bFnKTnQN
	 lHxY/YkhwaGfhM/WIsyYozbzqQZ9ZTiUAK7liPm/CS+QvRFPGa0PpACMwU26JcMQgKm7S
	 O9nWaqryA9NVzaEPjZK6VHPFjxNjvBRnUhzBuTAN1ryUb3abFwfj8eUBtYXajGNLSsmj+
	 z09qNze1cr/zpM2WtwXknvnbwYFp6fJH666cH1FTxEF7fV9a+qyUke9sX6PTjNEBcQ7WU
	 TbQzxNkyT9+30XdC0b0cVFmitddOir/Zl7V27XBvmRtJ3XDGKljnenT87/87wpYteUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=;
	b=ErzD+h7M66+IAB3TtJ9IqA8PUZFWn9UPRKl9YuZIPZlTCT107StrnpSQqD6gKiA5KNtc
	 fnoPoSd4BAFY/fuHowojjMnfzIZ9kXbylr7gBL8d4ovpmn55aOS6zVDP7EakDgAK2T3+F
	 HKvzbIlZXcEIgc3p6eU0DEWMYaZHDPgzz7v1NL3bSV6W22kHY7+uKc+vXdOnrzr+164kp
	 sWuTAufh1C49ZrF9NP9kLh9E2J0YLXhEUd2BqPTZPK/dLKFitZAowhHVqdiwKnwuvDgzE
	 tMeCtAyNimUy8m/MPIQWGK++7pNAOIX/WJ1pewRhFtwpLGx8xyZSKXHRcb/dFDLtVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gikd8+Zx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R01qyTzO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6258606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6258606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gikd8+Zx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R01qyTzO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBBWQ409541
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=; b=gikd8+Zxmf2qwtGj
	kaLRAP/fZHMeaKkYxVKxG36zhDAQQUlCkwKjw7Qmms3aCoDUbzD92Si+IQNW+Kcl
	maSQw6vqwdfRdaMhgi5dQ29wOCankxvmntbUPVDPFGUqXm+k2wKswaHqDrIY3mBt
	lZcG4zwMn99kEjX1n20POPoCx7y0NI4WWCEfBoUke94CNTGnY0Rg9rQMvuhmHs1v
	Vc+ydDzC4Ln0Lne1MVFPZGV8Qy/D2+nitSRT8WdpvUFgdYJXqkDTFmN0JW/6j2Mn
	0xq5mjlqaOiOHrd/jGmTtffhsZPIGy0k/IGv7tUE3pf2Wb62SKerU3GydWvYdO6G
	OJdo+w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gmys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso849689885a.3
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570276; x=1799175076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=;
        b=R01qyTzOAIELGk4n+KahJ6EoLZv9sCYUbEIDdY5rdbFR0BNFBMIBCLEwl6aMlD7Anr
         hQ+C4GvfrzvPENM3KhnGiEl7r604h3TUJTZ2dKUEVffVcBjliedzyjDZlQA6Jm+DHD7B
         uHoqscij8oN7BWFPBrcnFO8gtKQIHeoBf6efk/bsHIYR1Kaiu1MqBThWhBrLMjZsLXZc
         VAx1OaxjwAVzqREYvRsyf2MJUVIdyGiPLyoNTXsrRAveWV9ccos1X8JYa7Q1RNUn9v0G
         EOjDL5tfvAakE69YVgCnH+vuhmvWB1KLjWCM1LozeZ73QeQ1G9OAAw/Uoa9wUVpzgsrz
         SRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570276; x=1799175076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=;
        b=1ThRCByq3pLQEiSFlFVhZBiMu1KRMeaVamjbwOG10mw7FjNhyjJWl959chPrKDZcdz
         2aElfQ2zQgHu6b49nJs+uA7vu72OGXunXCUKOAWurlmiVH4p0XzrKsu9xysegx/jZ+ER
         3CwaAMVCuVOgNrVsTNKGzwgGYAh6O+Z7WxgPuyvq5e2wEdIqgI7gZaiCw174WIZcTMF8
         9pb60c0Z5LTGKI1Vj3El6TmBf9tNGKEWLRb82aakIJI+PssJOSIvQTqtRo0RpZOhBWPc
         OcNFGK0Xxawo8GqOfM2hGGbJKprUgunhiMX969ijJIk+fuAmxPyrL1HseHsMdPkEplJb
         sxHg==
X-Gm-Message-State: AB4q+uE6ySW8lXswpVHawNfS0uKWo7umOFMHuk4EGgQSH0W/P8MgollJ
	2kk5pnQNTQ1OjvnID0HJvzWve+4Jsks3mTxvH9uipFrUqlDENoYgWtDrYw75SsGkPI52mKWXFFn
	bsBKIP7Eq9aOJblUpuXCRe77IYYwCJay3+OCFkmT4138j7kOawTZTqdh863X9PmE=
X-Gm-Gg: AZFdTZfz8Y0xXxbINp96EGdoyMrWB6rgKUgwzhqVtsWVm3XwG/cPapI+d2YQSOaWkrJ
	Mrx6vR82+AQG8H3w4BWADR948RCrvRefmH82W5Bs9RwG6qMebd9e4BUYLTP07P3Bzi3Pm9XFS9z
	h4Bvz3GTojhg67PZhrhM5etil22ove1d5+hHVLJ0v5G+0krnwqhxkpzItp+7DRcJIYA5CR0iajt
	F2yc5ugYTHZghLvF6nNtOjLKDBTIRVm5iNEsSIm5B2B1mzqaha7taoY36izsITuno0QdHaO4Wh1
	IKkLWIAY8ZK/FtxXRwaOzRo3mAO4fVq+ZgPJXj8L2dpiD/mt6bvGWCiv5qj9qrUUsplBMoaJtpu
	oQNGdlR4neHgQr9wK2stZ8ybO7I382LCCFXkmizkTaktF/2jFRQDWeLCgN0YrZQ8xjpZ1wFxVsI
	OPNZeUfEr4kQ8vWABxgaSc3cpW0H52RUCNHXkhtYPnO7UgzNDSud98oG8gNff2eMxPnojvRRIx
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2acd with SMTP id af79cd13be357-95bd2262b6fmr2711447585a.68.1798570276161;
        Tue, 29 Dec 2026 10:51:16 -0800 (PST)
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2acd with SMTP id af79cd13be357-95bd2262b6fmr2711443085a.68.1798570275673;
        Tue, 29 Dec 2026 10:51:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0aba8sm5717929e87.60.2026.12.29.10.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:51:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:51:01 +0200
Subject: [PATCH 2/2] usb: misc: onboard_usb_dev: enable the USB4604 core
 regulator supply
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
Message-Id: <20261229-usb4604-core-supply-v1-2-ac5baae11e54@oss.qualcomm.com>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
In-Reply-To: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=976;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SVmsDxd+kUFNIoCiJL1FCdEIqEoANhI/9Cm3+2bR5XY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNAEeDh7GxXhTSkQpW7i/bu2cpLcjjeZRTr+Q+
 JAU3985otqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazQBHgAKCRCLPIo+Aiko
 1QaXCACjE/G/Se7PGm4QEqOZT6ZsbQhmEIKqJ/arxDU/CJ+ir6c6r3pDa7XjdRf0IPN24zhnw4V
 sf+gghCXGaBcemi9848p95OgekjzYr8lqMLiMjDoeSTdsWgjmAjuLbK0bLZ4DtYrybNLDScsYEo
 kx6O8C+SWV3aMuQFe6maIxFGMc0qrdWdcuYssp247J3OXXQJpsBuQEtrtHfv7+YOePndRVIpwUy
 W2GRE9McNv6bYLI3cAgAK8DzSJiotfb3yeoZn5xQlP+XrapIeN75Jf/7E9Hebtx40ibbjor1XkB
 6aEKiVDu8tZNLBJZXkOEpLwfjr53G/5QSp6WdIMrFqiLApCa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX5Pec8z5HhxcN
 UzQZfN2doGQG58XjsNi6fs/T/FwppChermXx7OLjsM/SHSRbx98AzE5jRDvdtv04xuPPZ1nX6FB
 Cqpzsb/iWotgMexNueT1YEm65rFH/mxrC7TDaNvxa3u5KN7sy01tq4bDBjj+YcahAcJTq3jtTVf
 AzOaVzz0rhTVTrhYQF76eH4Q3ArsG8FhwIwuoFIkPV42S+iVLG2WcnkeIqdsAgH4GyC60wQsNCW
 UdZUIfZiDYgq8YcH7vQhpDLkPoaOWv/C+5+fd9z6/KmnhVkixY+dLB1Nc1Y/a8HGyEZiBcp5/7O
 IO65l3mCsafGD9QQHwQtMxqjXpimW59GaR0FTFe5JU3F4eI7Lw4FkchmLSDpj6ETMxwndSfK8A9
 jQjeGYNL6xoTIJ/SmoPbeIIqAl4Ia6zcwT0IG4kg+qTUexoL7mbH8FAS+K43fcKU9IgLnIMlqf5
 fY8POX7F+kkZemprfoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXz1DDfTjYgY05
 5iBXHHETsI8towuuu6Iif+iM0/67ldG4hlotpGETqSE3sNcrT2RQeMCF2EnB1xRUifry8qCDd/0
 ulSQwIsykeDH7tnlsydyHBCtcqEzLKE=
X-Proofpoint-GUID: gzwfNNsV3QgZoCptudVZlV1UxjJ3oKtY
X-Proofpoint-ORIG-GUID: gzwfNNsV3QgZoCptudVZlV1UxjJ3oKtY
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b340124 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=LX7AzTROVOKz6jenkbkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290075

The USB4604 core regulator input (VDDCOREREG) can be fed from a rail
separate from the main supply of the hub, but the driver only enables
the vdd supply, so such a rail is never turned on by the driver.

Request and enable the vddcorereg supply too.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/misc/onboard_usb_dev.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index d353cf000d87..a983b475a81f 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -32,8 +32,8 @@ static const struct onboard_dev_pdata microchip_usb2514_data = {
 
 static const struct onboard_dev_pdata microchip_usb4604_data = {
 	.reset_us = 3000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vddcorereg" },
 	.is_hub = true,
 };
 

-- 
2.47.3

