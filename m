Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640505;
	b=P5gVR8574a3mlj901CCiSNAoE25lC8h3qLuwHlADQ62l+ARV39h3tcz1bw1afnh13VvJ
	 Rs+ZBw4Y2awcUcXREaIS+k38gb6mt3OeYlMCEhPqdAC17p5rxm+GpCA2mKdCgi2UAlTUt
	 fv6oXPZOOIh+LC5Yhc5yLd38/+ZBo4urszCrEn7F8s9cpZNp9rS7upcEaCGYvu1SwMmkN
	 bX8czVg0sm51HR9ujP4rf6AyU3fYPbniZ6ZHk66r1qij+/Q5xtLSDrHSNsDNd37UOID/S
	 Ead3+/gT+frySZD52wRnj2b8hvQIz+YMiM6VHusFUqJkoMtzbkdEKfvxiUhCzfH706Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Jh6MjKP/i+9sCxo5o8cHpStaCdxsyXE2nStZiBYLXgI=;
	b=zpqclRzAliEt3jDIdCdwowQRBXkO4X7R68emAV9PVRab9A+9radyBjvNSlJmRx58XNbf
	 heo6xJSwHkD0j1K+hHBsAhko2VwWLZziUxxAu3cBppf19/bP2m+NID8+3TyW/Tx0h0Pf6
	 3Y+YAwuPUzbx/JfSc+0+yF1f80BcgTytCucNzYJDVkl5Uh219hfZJS3eU2Bxp/CJ8y2s+
	 Z4FZcE38FZBo7ty3dHMuA/ecp94g5N8TK7Q21FQCvK/4q4osaBIcQtbf2cfktUucDTa6T
	 4XGutiXbkzudECZHLUFKsoycN9/psQE/1VO5bBhewI7Oz1Axin+iLyOvTa/LKFBwEGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YhUYOKDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuhP7dcw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CA1606A324
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 10:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CA1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YhUYOKDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuhP7dcw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBxl1408789
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 10:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Jh6MjKP/i+9sCxo5o8cHpS
	taCdxsyXE2nStZiBYLXgI=; b=YhUYOKDoaEnosvoWay6zusv86k8uRMKYR6/A1K
	jeuMynyi+5kui1OHAD2AN0Zb5U0vFpDD0CajdpqQxwRGj8wzlCEotva+rdfymlt6
	mEBeomTSR38V5N/RDHP9eRy8/VRnqMglhKUwUrSZAa34w+4zChlJ1xk/K6SIcUyo
	a+WOFGmBZhSnNBRNNcgOFhk3Q7nmxWrWGAz/n4rw7KwUfc4FSoajAS7RRsUi+EvO
	zv+hZPNtpQOywrYUv43RowNxUu5mUkSiWlrBavrRBQjhrfdQZjhIp5LZOxjxHyFl
	ClExcrFfcGIPcll/U+ix/BkOSgq+O2bndDzxWBt3868+aRWA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy363-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 10:48:24 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so6729516eec.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 02:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640503; x=1797245303; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jh6MjKP/i+9sCxo5o8cHpStaCdxsyXE2nStZiBYLXgI=;
        b=CuhP7dcwUmhLOYDFxTRy3AA9UQwSxpla7YAm555312Sf/Pbux0hpOg5nImNjOMFLP6
         IN80587Qz3OfbHPEC5GvfM5ll941XY5qFU4SeDzdkxWPvJ2zizX009GFcJgyqmKu3LsK
         kUmeVB/E1VCwzNqdNX9fMHWqaPneFeWW8gFOYSena5sKSutzV7tIF6anI+ud0sm1gtiT
         BLjXADKEscUcflgwDkUQe1bkhPW94DA50NlLA729zpO1RuDpZJMs9xV8k1MyuszGuUb2
         rV5lQPOMZlqinoykIvKbLCGF5MDYrKs7wPgQoSyqB+djMJpfp2rYsPSvtc72ui+0kyo2
         WL2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640503; x=1797245303;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jh6MjKP/i+9sCxo5o8cHpStaCdxsyXE2nStZiBYLXgI=;
        b=X6kHMMeqDzTWZ6BJJa0UygkkTAdrkE4LGACQ5drIIRzW1P5Ojl7qg9Ds7dHAHHgaOy
         Y1UusghgV1iOyiCrdv6Jssbcz+D+X3jCUbcXMfAtZ4U4nSbZX/v9/QHI9wU2t0qOxxxe
         l8G46xa0AT0SREr94CwO+peqZmM3SXeLjtTQT9ozZT2f3lvhq0Et6Ew3un/fYGe0y0CR
         Fay8J0nz+Lxh5GH7AB8cHhVigqc+OZyIXZmrjMOdAxtdwDoXnatTGUVT6FBAdHDSCsJE
         zisObL8QpH3W5d9zrsWPm3nZZprVMLzzcf7/rFY3NMs2VBxN9oA/2U3JXF4dIw91G8oc
         0neg==
X-Forwarded-Encrypted: i=1; AL+hErFgmdgKKFcE9eHvoSANoEIv2A1G9JhVvDnrJb6mlQoTCPqvHXdbokgSNvQZquIS0AEW8zakohzoS8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbsnqMmfpRT+AvUYDHv17XEgBtYJqieWKF18j2TmB0o9iGzIzI
	vDcaHI16wIg0gDh5Jyrd2EM1EmWaLskLJiGJ1N+mnzdwx/Z874ZTRtCQylGNqRjYRQKkLk8Xp3p
	w69P84DH3GXf+bMMinEZnnuweO9W1tS48rSELrAMZSyrFxOkf/+EyMrGaiMdtwlo=
X-Gm-Gg: AZFdTZd3As1zVX2tveXSJ7ctQ/pezfYMNY42G9qeG2vs0PVnNlfSCS77Gp4e01gvAQw
	Hh+qDlI0JVM7YwOxY/mGdqhGp93dWNfGRqQrPD+uFKx/xv+T7YfZ/O1uwAYYhUqhutYXFPczo7h
	ZxqJUGY9fjJyUQaw2bEZOgR/MDEoRv5alwFqpXMFjwV1KRsUwSgX/PPwp+xuo8vRMqhlbI0CTOw
	aau5P0j0ZulgfjAKrujNjzfv1oacWOIRpKYKVPj/f5lbNauOkH4Yt8xkoxgjFx6kxw4TzpT2XtR
	DooKgE3dS33d5Cr5cTYyRD5xFvL+LA9VKc9eEtsgZ0oZZC063mAb4zL1Dp7tetTHwTxnGMEbKXH
	E0bul/BPKfB+73wvIuJCOYAsMfCSTL/SSBvOETFXHMP0Iq/zRrb56X7sfECl9kqEXq5XA0Q3ouZ
	lxDbVOK+crQrwKo6BJOgoPMRlJ7lVZPDRXEpz9kCIbuwd8bbM6cFrNhHOOCcSapZ8EoPSDsFkxW
	esItYA=
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr5556687eec.18.1796640502970;
        Mon, 07 Dec 2026 02:48:22 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr5556652eec.18.1796640502443;
        Mon, 07 Dec 2026 02:48:22 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm41054909eec.12.2026.12.07.02.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:48:21 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:18:15 +0530
Subject: [PATCH v3] dt-bindings: usb: qcom,snps-dwc3: Add IPQ9650
 compatible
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
Message-Id: <20261207-ctrl-v3-1-eec6c12cae2c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAO6OFmsC/22OywqDMBBFf0WybiQZ43PV/yhdGB1rQE1NoljEf
 298QDfdDNxhzrmzEotGoSVFsBKDs7JKDz5Et4BUbTm8kKraZwIMEpYBo5UzHU0Yj5HHLJIgiD9
 9G2zUcmgezzMbHCdvc+eSyNIirXTfK1cEAy6O7kYOTJAdaJV12nyON2Z+EFdjfDbOnDJfmyNAz
 jMu6ru2NhynstuloR+HZ4Yfm4O4WKCcNhJriWnCojT+w27b9gXsOcCFDAEAAA==
X-Change-ID: 20260820-ctrl-6015e1503b24
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: iR1PnxIJ7uRVDR940F0c-gDmL4ayrfOS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX4rTSgFdwcxfz
 uJGUcieOnbGtJy5ukV9UukTOKlM3CJJiT4ak6Q025w3zTGevKDKFcxcMQUmQMdKmVgyUrKskRSn
 c1HhGjdcRga3Ub6Ty6q/c7iKlOv9XhoaqBjzIInOxMoOd8kzpS9i1pS2sEukvgD9e49JbV8oFpj
 q5c2Ynzrgo6b7seovPXCaS7XcDlVzJPuoDcJBz22UdKdjSrbDjBtQ3noP3YLfKlzKw7CMhleUxJ
 m4TfYM1H3cKIRLaD6S9gr9H+AYM73eTKUz/iVTbXnuNktx5ZBvhCOIrp+2zvJizg7c6T0R4wB9L
 osZh6ddvXQzOmWhwc9jF9EOQoVE9eQ+xcu5FrOOlpmUKSElooAtgepSEUsdlJuLqH5i0XQsP+Cc
 d9K9uIMsNe+t0k0W64GRU5aACndFPK7c6g94vytJBwIVJz5l21wZK3ea4EmClX2pg8EzyK67wxP
 lMrKCAaV97a0uZIRMcg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168ef8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UqCG9HQmAAAA:8 a=10T2-SsU0MHo1Rfz7GwA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: iR1PnxIJ7uRVDR940F0c-gDmL4ayrfOS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX/AI2cD4rdHjj
 aB0PigXAZxTjzq8npn8Yf6mASrHY3YM6374ryuDbQtjiw/bMkfyVUFXsddXElIuqA//MJ0B9CI0
 rnxEKxNQVjun/bM2VhA6E/5emIdkr/g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

Add the qcom,ipq9650-dwc3 compatible for the two DWC3 USB controllers found
on IPQ9650, using qcom,snps-dwc3 as the fallback compatible.

One controller is connected to a High-Speed PHY, while the other is
connected to both High-Speed and SuperSpeed PHYs.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Add bindings and dwc3-qcom glue driver changes for adding support to the
two USB controllers present in IPQ9650.
---
Changes in v3:
- No code changes
- Pick R-b Krzysztof
- Rebase to top of tree
- Link to v2: https://lore.kernel.org/r/20260924-ctrl-v2-1-fbedbe760375@oss.qualcomm.com

Changes in v2:
- Rebase to top of tree
- Drop 'usb: dwc3: qcom: Allow the glue layer to pass ref_clk to the core'.
  This will be taken care of the by https://lore.kernel.org/linux-arm-msm/20260906-ipq-flatten-usb-v3-2-13e4e0f63123@outlook.com/
- Add ipq9650 to existing clock constraints instead of new constraints
- Link to v1: https://lore.kernel.org/r/20260825-ctrl-v1-0-609e2291814d@oss.qualcomm.com
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..dcc60562c585 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,ipq8064-dwc3
           - qcom,ipq8074-dwc3
           - qcom,ipq9574-dwc3
+          - qcom,ipq9650-dwc3
           - qcom,kaanapali-dwc3
           - qcom,maili-dwc3
           - qcom,milos-dwc3
@@ -213,6 +214,7 @@ allOf:
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
               - qcom,ipq9574-dwc3
+              - qcom,ipq9650-dwc3
               - qcom,kaanapali-dwc3
               - qcom,maili-dwc3
               - qcom,msm8953-dwc3
@@ -529,6 +531,7 @@ allOf:
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
               - qcom,ipq9574-dwc3
+              - qcom,ipq9650-dwc3
     then:
       properties:
         interrupts:

---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20260820-ctrl-6015e1503b24

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

