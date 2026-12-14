Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263029;
	b=AGGFPr4wTj+XNx4beGSYaPldWGEWDp1F7AJ8daTBl4MofwM1EbSCQ/mPm2lRR3CHCmUd
	 rY/v2FfaK6VxZTuhkt6tnZzt4yZuWDctvnFlRDiO+FTjk9CBfTRYwKGXAyRQFNtCpifjj
	 /x5OhaZ1L/J6PDn+YSlAUwi6nN2BFsTQZYVjQF6LOPxE78/yO3TBxuuxn1geR9vcTodPk
	 IKByXCd0uggnA6PE1NsUIDlOzyeM4cygT6E0Z+mHigterGNDnVDPrPhCuV/4ByLSRL5rZ
	 SsxCZb9+amC4IJDKxqb1h8Gm+Y77slVZJD0MYjUonE3NNeAtxMvFe+RZTxeFAXpUWPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
	b=UjDlm7LfQG4jVnqJ8l7bapvIg49qjDbFjHiQj2d/LJ8QF3hB+Fi0+NTDJGJ/HOWxVjLM
	 EjqEc8D63dk/UADR3bX0Jx2h2VqORJrCXf09Z7LIJz24IhEFAXrchXDRyHC4Cfar6+4ee
	 jrkpfAx5CPdz6LzowasdkYBcOraUgUPA3MS8MSsmKkdMGE95UBlrSiTLCIZhSMHpvjyFr
	 U60z9vVpaOqz0WPjktGurNpbQOzAEHMuWJA+FZDr2G7VboU1hLSbSUKOdgdY0oOLwM5mz
	 GeFyTb4XzpPI5sFTrnYP1uOyEFwlp0uLFB6FXNsp1rcQORU+tfpUzF8Sqq/U1KJlP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpFHZV6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jtt4gWsz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F489606A32C
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F489606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpFHZV6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jtt4gWsz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk7VW3114107
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=; b=bpFHZV6sVTCBbxzl
	T1BBmKA4Yvh1GSXcQhqd7vJyJBmOdemqRc44NnXsPKmT7+H/pe8P2ZNhLd2PbIy2
	Md8dLi5GvK4PlD3aIuZ2vVJ4gQu5oSq/p6aUXKSlEALPLjbtCHInyyMedi6+VFSO
	qHrTggpxAYYBP0rCcGIFxe12yzNqbHT7Rx3RwzIKXHhleTwYWroadYjYqju2AumA
	1qfutiCaoS05fKsDxApZvj1jtR7l4ZISMr58TP8RxEaexaeS51Bpw0u+484BVJxb
	l9Thcsf02cYXnsJGkvpqTSnKenzfUyqt5sed9pUy6ntj6Fl48UtHlKkXq8F7Ihf9
	f2doaQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgq03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db39149cc5so640894137.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263026; x=1797867826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
        b=Jtt4gWsz9bs7XvQQf/o0OGZnM7jV3HO0i/DaFpMSh2kXYDU66HfYhvIlP67AM7+sI3
         Bt6f48bkxT6MLaI9mPZ9qKeEUz2cDgu58DfMTcpEvReCl2Gzy6imLb0Wp5oFAKGAGAWr
         O1Xs+ipGfk1XKvyKkLmqz6hfQaVbvamQ+fFMbG/Cqa7oz9AmSCWjWG4bBZibNT48L23Y
         3moQIT1s+swnb/yoitZO9eOmrAVgtbOgYzyMRk2lZl970D84IMpnTINguj25iCY/aSuR
         sv7fEAgZWV8OJkxKzG19h9QXBg3V3UMpHEbt/w2YeJQB5QZbkyCLkhXFy7YoyDhjwn+T
         QnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263026; x=1797867826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=daJks7g+g2QtRFoUOEuUiqqW4S2xHgiu8aC6IUTfXuE=;
        b=d07TST45bV29gBIPsPtaZL9wFRfbC9lcwvaTYiMXvZslPMs0HIqqS5KBqSDGl32fe1
         NeVcHOmJdNcva+VjNoyAd/Vj+0KpnV148a4ngQdd6pJ1rMXRX3ZfyI7QvWYR+sabDQAe
         biDmOGdQ3zgPDCvUBgazBK7dMcLa1yGD67bNj3YjJ4rg/HzXw4tIPRd7FKXhyDE+OBfQ
         jZveu47Xg+ecMR1bZ9DxtuJErDGiBjy31yFDWd/6d6Cul6FBQHsRmuRqah7Zxjsmj19Z
         ZBM2Xv9tRJZOck3BGLEVe7RBHOiigmhuydbNOOjvQMC5dUq+ZmWC0ExVQ6aNWx9CIhA9
         pC6w==
X-Gm-Message-State: AB4q+uG828akZq6yAwvXxPCI2z94c+a9MsQI4lhgf9q470EOQTuphCq1
	O4cF7MUPtsx7rRYPnNBvdZU9G7eiXTW6uqU9iYvYPPeISsdTGKdb0zIRBAsClzyijdpyeyVw1yC
	juAX+L/s/r406iWzOLa5SshpdybYEzB9+QSszRq0Nh721VCrnPeOJGvolEFuJNTM=
X-Gm-Gg: AZFdTZdQgZRccS82u4Cr53HeuaXnhrSuoTccB45M86f5w1zSMgEj0CE9iTTkmCELOAY
	sLlccc2tkSURcQFnaDpz4JRZfcw4C8V00Ai9tcxXecOzhLoTZicSbDSaoU7TwiBRsnDBKY4naNw
	EkSI+84CpsehMDXbY94vJ9hGaTnCs0WxmLQ7MLv2jC6xkBIh70lNwkbIjWwNTUYMlNFqV1yCHtg
	jA4rMhPu65qoHkr/CApshWlZ4FUXYHRzF+4mKscVwbNh3H3Qn/QodFMaulZIua4nSpFgKCJxHsB
	iEfhjDLYjn8Cp6184ELR3GZgtLQUDwu9mbxDNqacrErqHzvDUjphJtyozlerDTbZ6dFL97nsYwf
	HE06MAWcHow+WMFHCoUTI4J0yTfo31RKV5d66uDjokU4bmAG8EoXE5UjJ4fcEeX3DjJ2sJynR6D
	BSmnDS0G7EaaDHljdMp4VpuuRTv59QEtbdTHhbexwdhom5pWc8TiWfBj0e9XaLez3R/5To0/EYW
	g==
X-Received: by 2002:a05:6102:cd1:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db88c9e9ffmr3284766137.9.1797263026402;
        Mon, 14 Dec 2026 07:43:46 -0800 (PST)
X-Received: by 2002:a05:6102:cd1:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db88c9e9ffmr3284755137.9.1797263025836;
        Mon, 14 Dec 2026 07:43:45 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:39 +0100
Subject: [PATCH 1/2] dt-bindings: usb: cypress,cypd4226: document the
 cypd6239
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
Message-Id: <20261214-seca-usb-v1-1-f96855d06256@oss.qualcomm.com>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1893;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=0AAwt4xMkEqWOrlVRAcM+7ncPbWGMmzXWBRtmmFEiUQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tgMukLbuVyUZKd7eSKqKMbAC8qTgr6eTk3
 efJHaTTiN6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 wyFcEACnLzuEbgK2Fk3mp+6U1oNtdHNQoDYv/bw9HHypTuR1if/h4gU8lsMZZNZVOi8BDco1YfC
 WbycQ4+pR86EKsRZuTL9cPwWCDCMgfZqM3xU/haFFiO3CZ5BgEccG7DyrCu8V1G66jtqOt1Xtny
 DcIBepZAa+lx99kXVZnboBa1gNIVEGL3A3iuGMcAuR+cid/TuguUK9HzP0kmAywsy1Yu2uSFNAy
 lXLLNoJH5sN/3ttoDBTWn0qMJccm9v7tlgkouETL4AlKTwYvH1u/I4z8UsYFp8zxXJJ8Fopezvc
 jT1YwjDjYsBskt0jl2NLG+W8TofkTX4trwSsnFqTOMPETmpcw6SYzJKm3CK3oEOVkFuzppLaCKP
 hgvTL+OyyU4iE1uATCekOqAmTz/LUG4LwBfwSHyqvGybpMnQgtR0uB6kLrge/0WbkcZCbJfxY8G
 a7MM90TU2yRdbcL75/Gpacorw56haxigl6VP+zNA4qtLUTprNiqjYoUQT/Uv0NToYNOoCiP176F
 Xzi4dWQHCCOm87qtGYwP3Dyq30H+vm+6ZYRF8ji6V11Yuis7A7xujV0xr8OkXXQjxRupQdJ/gFK
 uCFqlRLBHxZHOn/0zjKB4jjZQcrsoh0gKtPdeQXXobyseuABN3lcE71gd892zkQKdkmmAmMpCdY
 Me4gFHc7qJ/rDTg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: dtvIK9UX5g3kWhd3B5DOmATXhZeS3p6U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX75amqKm1pZgf
 jhem/bJgSsKow6DFCqiMxL14hweQ7WqrCGI2VXnuEgixZwL6SUvjZg51tsmb1Uy8KwQ89ALXFcz
 gysToKSMTq+Xeh+nRC+nFPo/1bbfjTPU9cv6B406VRbe550l3Ru8KTI3ds5xusrllSg7wB7keSn
 vPo6iXdB2wUvBAYT6RNH6UjmyuoM8Bz6at08pv+yMwnyH2LHSwPYfhu4VmZyGg8kDHvwE+1oEjW
 cxyn1znvFCasRF6zTSibFmTMHKN3lKxypV1HevgdPd+wm9AIua3iE//2YC4scWEixyeIOcjHMXa
 GKM11BFKNlQYzfeTEywdvHkhnB3bA3IQoExL4uZddyws9MFVVcrMLtyK7dolySyrdTZyh2UsQwG
 gVYDG+EapPgh9pFox7SaSUVjY1s5q/ZY81LqB9THV+vOxU8KLo9xjrug1qiCDf9hFQiBjQKZZeM
 /mFCi+3/Y2yARJQiuFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2awFvMgLKKNj
 Ix4xzW8QPum8ApY4e4Z7bM6yZwr0kry0Pw1O+f5MRSD5W7qdpF+48WkOYo6VAHjaPWXhq2ESAFw
 IR/hrZR7e7vK5cKQrVJZ1nYRnpe3//k=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200eb3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=Ikd4Dj_1AAAA:8 a=Z_-nxPJ8pOV4sKx3yhUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: dtvIK9UX5g3kWhd3B5DOmATXhZeS3p6U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The CYPD6239 is a dual-port EZ-PD CCG6_CFP Type-C PD controller found on
the Seca Ride board. It shares its host interface with the cypd6129 but
s not documented.

Add it with the cypd6129 fallback, like the cypd6229.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
index d923ef82ecfaaee8e8a81ec756a06f61b8e7cf64..4e6b9ac32864a49feed193e199a6ca1a20c78e58 100644
--- a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
+++ b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
@@ -4,16 +4,16 @@
 $id: http://devicetree.org/schemas/usb/cypress,cypd4226.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Cypress cypd4226/cypd6129/cypd6229 Type-C Controller
+title: Cypress cypd4226/cypd6129/cypd6229/cypd6239 Type-C Controller
 
 maintainers:
   - Wayne Chang <waynec@nvidia.com>
   - Akash Kumar <akash.kumar@oss.qualcomm.com>
 
 description:
-  The Cypress cypd4226 is a dual Type-C controller, and the cypd6129 and
-  cypd6229 are dual Type-C PD controllers. All are controlled via an I2C
-  interface.
+  The Cypress cypd4226 is a dual Type-C controller, and the cypd6129,
+  cypd6229 and cypd6239 are Type-C PD controllers. All are controlled via an
+  I2C interface.
 
 properties:
   compatible:
@@ -21,7 +21,9 @@ properties:
       - const: cypress,cypd4226
       - const: cypress,cypd6129
       - items:
-          - const: cypress,cypd6229
+          - enum:
+              - cypress,cypd6229
+              - cypress,cypd6239
           - const: cypress,cypd6129
 
   '#address-cells':

-- 
2.47.3

