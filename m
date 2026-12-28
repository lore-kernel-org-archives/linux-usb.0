Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451965;
	b=Uy9sB0TUpf+xFx0ZHC6VN5929S191PXY9js2elh+iBxoOFwbIfqYYB18ayvFdta0FlDD
	 gWbNVzfhOJS2ijH9ZOgXx+mVdUlvm9zr2lL+OsI5XusVP0NkODX98PYZ9fFP0TpDRG40X
	 Q5o3uGNV3AM7PCN2BDC5IiFS9KpV+ZynRDbMD/90oaQxiTqnJ6A0VXEqlhYKfCVoOwh4B
	 9+iAg9QRnq6q7gfVnRudc8mpegytmmB4MkFxNCOXtw0alzLzxGsIlkBNsugiNQUjInsU9
	 3A5aHv8R0gSjZtwFUHOuo7aBjyfNitGwrhE2RzL6LH3csaJpa7RJtVyZS8rpszOBqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=;
	b=cTh/OYAo0F4vFWQg7/25jpnrF6ndj+3/qaY85yALvJyHYyuGBtxEMhuH/qk16oqQx2IH
	 TmP/s7bYLsbDs69jZgcAvyuPsZ+TNq7DiY00T9JkK+3yqBlPh4iNLwjEUBwK1xvhNzJCB
	 SKi9GLGN8KilyBwq45cAMjP1qrr6LWpQEsGI2C1UmKIaOsAGeZh7mIInonHW4WWUmgY82
	 HAGO90gInljPrWvFvkGwRCzRmcVDIiznk9fHcwSi2Ar0dr7k8RTZThwCxU7NMscz3mUKT
	 MNNkJmVyaUMVS47oqtT7XtLdmGBDd+gQ7tn9wfoljWHt0Y+aMf+UWr/1ejpCCdI0tcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjXpcLOl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcT0lH3T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55F1606A685
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55F1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjXpcLOl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AcT0lH3T
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS8BVCp198148
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=; b=GjXpcLOlYJZfkd9O
	n5HAF/S0ugHdAWkmv6DnEpVWsTFScKODnxINIsjAtzVlZmc4LKrfE1NiqqMKlswj
	UdBC1NORNcizXlc/pM0AtRyUYsjEeD5bW6I+z/0KdCT+NJ4JDJpcwbMkbW5tbi8e
	823W5lE5wi1LpNvKPZsdyGrykRuwlDqAvVVK5I90BXrxFam9z4qiD1E3CCtbZxNV
	+GD0NeRHzUo4cqR7lHGXj4I5A3NPpYR00LsQnk5EC5WM0+VESOVaw3VPCwAFhINv
	mD092kr1PZVJ2A/IbGinmQlnhBIdf+fX7D5I7ftB3dvek4j6+V/qLpSwrXrQx3/n
	OUFN5Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rra5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso1367361a91.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451962; x=1799056762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=;
        b=AcT0lH3TF3XgtILIsvcCmnn5XNUjdlidodpRQAXICWK9t1a6IXH6oaGIug8YjT/n6s
         cwwC/1sQM9kpRZ/erA0Y8mC4i1rMvgkq3P6KhfzaFqLMXBPPU+D3XNwHU4bB320bCfNX
         IZO3bWQL3JZPThnCJD+L5lgbN3AetNiYRBZH1LqXDxBhixwZR5pm/5gFim/i3P83RHdH
         yZlwxOQp5yGWMjcU30SnmDizJSWq9BWf9PR7s7bOWuTjt9LYmPaRyp7ez+JZmyEmYsBL
         cHsiTTqMQ1TVBMDriOnYtQdB5wOUBLWCo/23C1P3o8kR5lMwW9kuwTnvLXXWHyWBnE91
         XaCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451962; x=1799056762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TmfQeaOU3+IRWkuLeYVKukwuH5VIzgNvA+xofrd0VxI=;
        b=WPKCw9IQDQqx4s58aBlNyK3k3Zzifka0/U3MmqjQLGiji1E/aLmm2OSSQ6xNzrja5M
         y8Mf18ZM+DGZ65iNz1ILvR1iOhiybU0XhU70XCX5IDpuBJguwV8Aj3tJtOEcmj/4Ct/K
         xjJEPJGE4iii00iUhT2c13x+l+pOrExYAjtg/Qtz+FI9Z5l/Ud3oro6QFAUkrzTi1DNl
         UgxncMA3XD9vKzBCre6zbCavLCIA0bYUNFRMibmgcg0pde3K9tWOMUACYneZ0W9/0Xit
         YvtOds1Fhc8P6kwCqsBNUeQjC48f2dtOuALLfaSupDkWaT98tfy9PifehPMlzC3tHjuL
         sLHA==
X-Forwarded-Encrypted: i=1; AL+hErHIS+SGzHFJa7WMTF/wSod7nuCdwRMgZEadsoOo0oLNjnsT1GfBl9p5BSrSm+OctXzMgO8UaeyEZUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1tm3OUVNq7MD5kcob8X+6oVJtSxFwAVvpcc8Yx4WJRkAvDeT3
	0Sa4gvwl1L++kcsy2YABXOLwRQYb23+CHN29D7M29dW+MQMQWpSI4XWnInuHbFQPLMfUIklpXtk
	5qQ+g8PlMyHI4aVYePzn9s0sn4w4IAEkmB2NoZT8496WxIscqQ3oGIq2xzq+NjA==
X-Gm-Gg: AZFdTZeV2bbTQTMiYtWbcbaG4iAD/DIoC+edJ3flddpqOiMpeKcsNRMTDdeTk/kJv7I
	wziJ6uCj7GeXWUMsOQDDKqQB59IiPa3sKxXR4nkqD0JtspyJ6SDKgqyMEvb7CECdGQBBTQCEZuJ
	b2+lEQzaYi+rNYXVe1qFGblafxDxoC59CnPI21yTZ5qM3zt8wylHtRpPpY8ML65c9N89mCncLQM
	hhFKS1zzfEBaXc7NItkrOyuLXwNpwvSceC7QuOkgZTppgLUNNUOvqgLMDrJ4SDoZ5wh4YCysQcb
	nvH+bDYdtzzLTdXhfbZCBOjyaOTMHXAnLMKirpflKIOKY6IvkBh1OD+kZuufIUlAphyB3a57MFq
	c9ZHQYvPNook6zwjWmWlMeMEwIIY7R6Ai+85Cfp7+aC9Z/C8sIcoL3jKWlb8sxge1wdvBF215g3
	K1zl7xJHFGRZ7xGw==
X-Received: by 2002:a17:90b:1847:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3bbbb483335mr15661013a91.28.1798451961618;
        Mon, 28 Dec 2026 01:59:21 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3bbbb483335mr15660993a91.28.1798451961141;
        Mon, 28 Dec 2026 01:59:21 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:20 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:29:01 +0530
Subject: [PATCH 1/3] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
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
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-1-620b971aa401@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=962;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=hMfNVXybAMa1qsnxUwxhWggQmeZRws2YoF3BiWdj90E=;
 b=5s41VzzvZRve8cQznH92KOc+O0fr4BwA/K2GZV3zep/DWPkGYDS8+1+BeAnDLXINe1Du6S8RD
 noGYvzwgQeJBHBdl0pohfJnsIbYppQPi9oaHrlWnMmD99JAuOEGttfT
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX+99N2NGgZu+C
 JwHN436lu7lU2n/wsPDTzPvjEjxyGX7l7i7cW20bcy4JDNGcGJOuSXhXcGRqQoKM9NwLteo229D
 jFBWF2/Gb3WuP0b67JFxSxYXE5U1T4ayeVl0ye3hKZmOF0dPKeveYIpd2w9dCcJCYka8kgY2rAb
 X90WQ6A8zW86LbAO4yjxmdQhfv5ZgdZ7Jsnt5GcKfr3oGQuqLPhbBQJ29DAkuGKEIpntzstg/bf
 uh7X3dRg2LEuP2T1JtoYx2qV1MJQLVgvz0bNM06I0fDOlyya7hs2WmKXYi6O7p2kSWzwS4q8YCp
 YSGS96NdIaSZ26JOuFfZQS9knswxL1jj597Jus55jZaVR6wyy0WfY/NPJHUD+KqGlLJNTN8+SU8
 YKuVOy/EJwRFDF520NhbwNqhsXaYffX5J7b1yLze28madyyo2oHVLgk34ogks89wZ+0h1yw16M7
 Md1slFIho1BtKNs1Uvg==
X-Proofpoint-ORIG-GUID: pgHI48rd9aDrW6m1Er15TeIAqfd1y6lt
X-Proofpoint-GUID: pgHI48rd9aDrW6m1Er15TeIAqfd1y6lt
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b3232fa cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hl7zfgSD5tn1yknCas0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfXxMkG0KtWuzSK
 6Bjj8/aNdZrFUR4/76VT/GShxE3if+u7FCcGtRQO18qSILy0Xo0F/8z7GvuoeXtLPD+ajt46n7z
 iGNx9TTe6DESowBEG1eJtMgfSW6FBxw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280038

Add the wakeup-source boolean property so the Type-C port can be
marked as a wakeup source, allowing VBUS and cable attach/detach
events to wake the system from suspend.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
index 84ab93e70d99..1b16e32555f9 100644
--- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
@@ -86,6 +86,11 @@ properties:
   vdd-pdphy-supply:
     description: VDD regulator supply to the PDPHY.
 
+  wakeup-source:
+    description:
+      Type-C port can wake-up the system from suspend on VBUS or cable
+      attach/detach events.
+
 required:
   - compatible
   - reg

-- 
2.34.1

