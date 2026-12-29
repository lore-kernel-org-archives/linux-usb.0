Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539334;
	b=XBZezqTzQA4u63qaSJre9TqUHGREEXRNx3vYGyFTPYJ9uXi/90tGIZ3+jwKgK3Tfyf1a
	 bX6XXWxsvBVQ06e+7Sn4wsnyEWX+gMM6s00EsJucYPxEjLQlbqt6/DIAbuytNaP24BQLV
	 qovCOFV7oFF86WsJ4WIIi7lXD6rdL9OJ48W2jV2XONJH7j4nYw5spPl7tMB8WkLfvHrBI
	 fy2Z1otYB4n1ZsbcTT0dxkmEuBi6CHBFkXO22q5BdDES9cFLpWo2WsQC+K5QLVlx4toVf
	 ndAWoonky9d9+1TK+DeLamtGplNBqq5ua++FjGaEFMdD/zOKVDe2uASf0yt4rc/9L0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
	b=oby2XAcWitWZPGEE7ne70copyLnllu0IhpMsSd5ho8pVSN1Zobf5U3ik6n1gMGL+WYL8
	 k+0AeaTY0JMeKg9x3awNEB5ih/+SS447NUQwAFHZl5U3pAO34zMsR8f6Hwgps0ZNuPkmI
	 TBuJ4P7Vk0kfQifXaOIMchCyTS49bFXKJikHZ/0rn2cZ2vAIlvhs00j9iPjkIa2ADIsO7
	 jlqFeFiSathmXMwE5hTLSn0FVsJ9tR7jcrQ4SwItwEL6zJUrJaaX6/x7T/h169zZUGVTV
	 asJqtT7bu/Hobz0TFHL34S/Gq8ZtcdjMVFncEjnd0UQnxojmO8Z5MqCfmDySK0yT51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L14M+zY9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zvdztr7m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745D0606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745D0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L14M+zY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zvdztr7m
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kZ5k3266812
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=; b=L14M+zY9MJWH7TKT
	o0q9PSUE1SL8+lKBXv2wFTb4tD8V1QAECI9LC9oeSOnfSb1vAX2NtI7xWPclSOYs
	uFh43KFvBPdiPMYA89rddCqx0DNonyrJemBQWPjpidq21fg4Qvy3KAt/ZMmU0dZc
	4s7GDWrE9PKfjLUKtCnwGzPBfLXqfdX4JY6e/qIUTgi9khTPrmahj7DplVOqiRME
	XIAWEDZ/fAv+tCcviZr7yA6Fx3AdlNzZzOR68SUog76uD8SezTA9oleBqLgd4OEL
	1NjstlKystL6HgIFdRjdBtMlvIZddvOBNxXY3Z7KuSRYGh0bxQneBs2Onpmk0Mf/
	o03Ysw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8ebq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso84890105ad.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 02:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539332; x=1799144132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
        b=Zvdztr7mynm5IdzfkWCUWPXKTlBIRWMo+VtkrxiwQ8CJhF5kXVNHBZsTWiZh3PvpBB
         MAcFU9O0Z39xJKNoEfBCDBVK/+trdiBAVF4UJSmyMOgwBjcH6JVSTWuvd24qQy4v4HCO
         KK5dGxkNnxJSYL7/pxBmVdrqaKRR57CUXjTOpYgqkLl4L7IaSUUnFVONHl0lW2xj585e
         KDWMN7wgYzXnbjfZwV3nJquq/PwU6oBcCek4U/x5V6GtFfnZCm+iOyo93ogNYwFRh+TR
         E4+Ie1ai0kApswFcpAOaq1QbmeirbhGgH+BrNKWG3eGnG6tL17zD75lUH50I5DLBZtPO
         auEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539332; x=1799144132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
        b=NbUa2vO8tIuybXQdqc1BiUEXi5tvKi3c00qMWm62NTibD4E3+ZCXD99wZsuXQzM9hM
         k9LHB7Vrmz3JmpcyIRlnTjnTYsC0q3yUBC7U5sevlVlvqqjFphvRfaifh/3us1Si2gu0
         He/aSbi5slixtH/ABwF6zWjb3cWZMaSY/+aCPqq0wA2f8zdRQyeYuZnGyVDfmeEGGNF2
         l3xzKPxpovyIbh3M0TQMbqnh3CNGckETYVPK08nWmgfTR9ntZ15OxmaeUjVd7UkzxKYn
         wIl2KHZG+/DA1AS85/vc2xDRfzs7FpgCHisudysIR7ImlkOJbxf3Jc/9PHY6m1rUqy45
         OtNA==
X-Forwarded-Encrypted: i=1; AL+hErFWiFjjh8v56zw/pddOK0/7EFjkp4bYElS/wuTxlqzjd9ZKRz7LogiASkB1755OP75DFuQUyu9wbbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSxIkNWRVHunuV6h/RtmXWgeSSl572eu86D365R0GiXG8W+rz/
	xaA95RgbJFWH2Sw4+ZCqxtsEiYQwUEDU+Kof7bS+mxN+ZP0lfh5YKGmcSS8ERBvGVJ8inq/mrHV
	eEsVYIsM+pq6cF4CCQ7Le1EuAVLxPtPxVhm42SDhzfvm91XUeKItV1o8oy1YQUQ==
X-Gm-Gg: AZFdTZeoC1VPINZEaIZIEUrLXe03uzD8adXWkOZe9PZG1fCU+YVkpdy/gw+VhA42blK
	vSLq2qGrqv9QpVWyyJuTMoxxF+pUId6lIZd0WxEa63V1R4ZHtTDevpAgMTBEOIFinRc0fW/B67j
	2lyVRJLYzUy6nWpArrnPCA8sgyfU2FEwiWuT/XZAxxCILxYUCcWwwLMyGoFRH6sTTc+CmmcTmiU
	x4f3DM8m4dUMPXxRVDdeO8FHSLbLtGXdD2jIURrNp6JX+blzzzlw60GDsQzvK0XpRX4EOXnH8lh
	eKaNy7Op+kgQOW8VRa7CvuxzW5rjsBLbytgT5k+/l9EAEDsTC70XIOyNpL9e7dYo4o9WDbI6vKU
	WnYKT2lcYZXwew6WHh3jYOXbMHG6OKF5jG73ZjMzlnFY/AwqzSLwytFBsHFa16o6qb7Zkeurq+t
	9wusEQP2t8xfqcaw==
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr216576335ad.45.1798539332330;
        Tue, 29 Dec 2026 02:15:32 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr216576095ad.45.1798539331890;
        Tue, 29 Dec 2026 02:15:31 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:31 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:45:20 +0530
Subject: [PATCH v2 1/2] dt-bindings: usb: qcom,pmic-typec: document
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
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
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
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=1035;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=H2jIMH1TCrBGtwB7CmFbeYnfm9Sh2qq3ByJJqb4n2jw=;
 b=gFbKV/747i+sIMmmzw00ANZiWfOt+ucPdTzClwFLmSm9OFK+w/ipfUgEsp6eUMcVscfpwGbWG
 fLW7r5PtLdaDDA7WqnbhIjvz/J8RqOjhukxenjdeHNHM882zmYLc3cL
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-GUID: N13gWwQIBWtTc19kY6p5hLre5Lc0KQ5K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfXwo7PzfTQVBgI
 4GjGbJdF4oIRzkIvJWK8j8QEO+jtLljqBPpvDieXBYoRGgYKyZ67+y2Qa828ugjaJopecQTO4UZ
 g34k6BSKFdHRainA2PhLSvMHMRPnaX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX7Fv/07D4HzjZ
 FMcZY0RpnoMinEDckPmXXlLnguuBspDnx0u7khHsSVYPqbJiadqaaFIRxhF8JDEl/OD49TRGylr
 KibZUl9CntmJYQFrjSEEAd2VoKherqGlVoCkJlIra9A0nqv8n5vlJ7otlzfdCki0xFayy8A+6XP
 IKhMeKwEDD6lbyuOcNk9wTsnC+5P3VjWNGXChJtFebUKCzd+iuhH1qTrFG92897yrUPtVrCaVNT
 a4JrDuzW2bmtR4aRkBdHrux6l3i5VVJAvPVaDLnzSAZFkdCJy/TSx82TIF14F4lfRq46Adrm/ao
 jQi8NPmiE4Mq26fmfVzb7rQ5/86HBNqmEuQr7Mx9NYQLVLPKDRHlQPfqZMnpCXDBd6uVb0YxjgK
 lRCgutv+iZ83v5q0ZBmNXoA68G2XiVT+sf0K6II3wzJ8j8rQYuJsyTu04hPvfFj2Iq8AjwzVg6t
 0/7LmPaXDZt0t7gJIdA==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b338845 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ruQUYFbh4qxG2HThlo0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: N13gWwQIBWtTc19kY6p5hLre5Lc0KQ5K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290040

Add the wakeup-source boolean property so the Type-C port can be
marked as a wakeup source, allowing VBUS and cable attach/detach
events to wake the system from suspend.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

