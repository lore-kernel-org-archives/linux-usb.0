Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570276;
	b=geyPoepPMLFRKXVCmy5odWwohV1ln00L5/NsSZJm4lNF8KjnnT+hIUK/b1i1adqkJFBz
	 z14qVnOWU+uTVR61uDGAASvoe3JWEQId//HQ31T2PX/d46ZSNbS+SrGC41wnm+LoOngXv
	 c8BTAdiQJU+Q9yr3Ui00hJMvs44OGNoBorfWrBJBeEkMe6JEdOM+iFCnbUon/EU5cMQn1
	 ffGgg58N7Y7oSXB16tgCNfMQtahcM5BFxHTRWnufXYhM/+66lG3bvToI+qEn7wFMlxAcm
	 YiaVpZV01rBDWXoZKHZCXW8mg0I+oAEFJZehMRYwzgN87lozep24HriQdgt5ThIB/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=;
	b=xXwWPF+IcwDoyirJq5n/gFX4cacdnd45aBisAVLjLiVGmyASS8pFph1HqGTbs9phO6YM
	 HLNXYLBKGX6TMMUF6EmoXp4sCjpvbt8O+0KhqbCk/H2R+bMgUL5ac9/Wf6UazDeQHV11J
	 g3hyYsPMWn+cFv1ub8JCuOL/dZm8yu0jNBroWuiOYzorK4lBrS2kYrp04YX+68PPqastT
	 Yd1EDuclnbGMQUZI5e1IDvFOWqId0S26y0+/Pq+x0P5+x4+xsUPXVfv+lN8BiG4BAv/89
	 THXOfzIZikM2Qv237diX3gv4jyKY1QTm9qHCObmSFNdSjmz4GDZMlKlku9eIRIc3TKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wb9UpXDw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAtJriU8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8E8606A68A
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8E8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wb9UpXDw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAtJriU8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBBWP409541
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=; b=Wb9UpXDwwIzCsgKU
	oYLLF2pfjFA4Whv3/9kELiFAdGAgcm+B1iKc4ktDeLess5zW0nk07OrYgsdyXk+K
	1ebhtJ1iocMh915OVa9nV6QsnKGFDdBXHSdivBTImdN9nizusA8JF5wHKarAFbzZ
	BCgW66VWpaovyzJ5GTEL+nGqNwljl7acS1eme+FxVePTzC6EoOWGHs1RPzjcYhrg
	itT4aMdbCTgncvBRaNu0Ze4A241vV+GaKpAa+1F4WVhpfiPcDzs4qJOh0vRQYSdX
	kPXFuz67wIS6wrXikEAY3UkFdHBJt7O3msCpbXt1sEfvkVO1rRaS5eRJOuBYvt1A
	TRjY1A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gmyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95446817e16so1185864285a.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570274; x=1799175074; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=;
        b=AAtJriU86PqQvwLvHbYXJeOuDrGXZxoHevouSj9EUcGIbKjmuJwjFhAS1z9R0HAMlT
         0tWa3EFRQfe4EwS9NK8y3Wx7l5dYEvZiUPUH8uSDwWO2HQ+YkWYewP5BwNQGrb8I6q77
         CJaWVcLnyZb3x9KxOcDvxCf2qhB7Ikn9qkIcSV9HRVI+yz4MqdO/4CJ7nURhxXJLa7zH
         a05SbejEWicp94YymtEqH5sjKIQk+XYW42lCzdqwUuAJoQzdYT6Dww/7og+PCMXt6fml
         wfEhXKknjYLozmaT3t7nNqi225XpBPMZyHhrtm9VlhhwdubpOM81q638+Mt4mtXFvoNL
         ENxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570274; x=1799175074;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=;
        b=dZdSHqVLvdYLHCXmRLLGVHIJcLQSKdzbxC1Lp5cfyz4eENxGcgmSEkT6nhrXwexVTP
         cBCgD42T/f4S9H0Rzm0xgh+dK7iCZNOgFp+ioEUcu1+v2nuTyA3862KrDQ4bHdAN7YkJ
         nEWlsX0ZjlQcHdbiRUEmtUmRkwblhBr2V5tUW0/41M9euXj3TTWhOvhcp9CsYp9kSJyY
         2AIe58A18cPC5H0bZ3/A0FT4mEVupMoRYHrGzNfsTSA0UFFplfSPl1hD13ZmiJWpMFC/
         xoN3XXjUX3lc2be3f9+Xs3fpjMn2LuT6ntJrSvLIP1gZ/049fFD0A5cyrC+Muvn3tg0K
         iO1w==
X-Gm-Message-State: AB4q+uFfZ07Mmo2iXIhn2TXrFWPAUzlFK9g5dbFpfjkbny0CMl/+P0oL
	KSMZNODaRhbIec+Tpf/G73tJr/NExUOi5J1+n1dkY89XOUQdeFWZYjiXZCTpkmvWY2fK2Dr1isJ
	ynbwgb00FSsD2Zim3TWz+faiCunLn8Slt8mp0sw5qi9SFguG/OnrZHLTAgLN362Bo1SXd6S/d3A
	==
X-Gm-Gg: AZFdTZfemKoseg31fv0dRQy+U4oYDYWFJVjfaTQfL+g0ve9uWTHqCoIdB3rXSN0H/Bp
	2PXSgYbaCuGfv3o1QiWNZbgIiBowwRwe8POQEPzDpCIoMiq63CzlmAGyP286fq2mxtAd4OitCCL
	qfGKkc8yZCSMIUpbbJcAO8T4ApAUGip/KpvB+Zyc+cnHRvq6ZwrhKOd2KeIxi8lRldhfJgtUe9M
	qbl4SM1Zpsjuq9Oq3ffZBrSIc7lItfkpv39q8TxjkqbTr3Y0ccvuAcAH8srJ5r2eKzQSMcD3j78
	4E588sM4yu1GFnLNBQpVXY4iUCuatOP+pKzu+8nupYwx+QtSsOzVgPjW4cZh/KN6wOlWoR32lOK
	4h/6RRZYa3IoPRnbOaAn+T/pyibqoaVyZdLUbe02S1WVyqwBbmZNWqAvki7T9wS4X9FXjlOQqsq
	8na+vePXswK0H5eddBMvb+zQX/1L9VbN4L5uhV6DkViR7KeFN/YfU0zzs6gYMVz3q0wgyXyz7L
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9562b93e29cmr5146325385a.36.1798570274299;
        Tue, 29 Dec 2026 10:51:14 -0800 (PST)
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9562b93e29cmr5146321085a.36.1798570273824;
        Tue, 29 Dec 2026 10:51:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0aba8sm5717929e87.60.2026.12.29.10.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:51:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:51:00 +0200
Subject: [PATCH 1/2] dt-bindings: usb: microchip,usb2514: add the USB4604
 core supply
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
Message-Id: <20261229-usb4604-core-supply-v1-1-ac5baae11e54@oss.qualcomm.com>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
In-Reply-To: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=at37HghI9/1gf7PCRMD5hK8M7oBS+Kr7Rmk6bTWGSos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNAEc9U4ubKqL4FgbZMzoyFmcyRUwM9NW5lHoV
 cSVGzmdq9iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazQBHAAKCRCLPIo+Aiko
 1cSlB/9Gkk68KBeXiVcKoraPFsUxGbc/gdE//TiXqQQEL+vN4zEArNRqBdK1geZ7YmLEqtxkXFQ
 sukSWFbVQ8AJBdo0mVOe0hnztH5/QuuPJ/NItXM8Zj1Fyye4TjioLKDYxZm0sLqrEnNJOI/GtIy
 aGDapy9UHv7IkystC0Bz5ap1hN2sU9AZWY0jwPY9JbWYiVzSRf08M6uuK5W2tA9iUXYsA7BKy+h
 ObJWAOXvRWWhGNFzn+pWaIO9LHRwbE6omSndUrXSrXFOyWRixru7eOWa4N9VOYPyZQkHOMNE9Ua
 IM/TIADpTVE4BROwXBs1+or07HGZBDTPMTk3qX1pNE8bC8nX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXwUb9q+V2vRFt
 GMBcuTwtXvQ8rFEDJ1/PxWxXS8INrCDngG8CMtvHLpEDqWYKUTzGmaoet/hus8FD5c3OAn86x8T
 Fa8H8nTBlbSe9VfIGjaMMwaXsoqMq8y3P06j8PHNRsG9O1yYtWvuEQWNtv/b0awKOjDtkngNGRg
 mHkuj8IQkz422Egs78VrcETgqMgyCOJG32VWASfhW4QIkqx8qZYVAykRAr9AMwNjRbKzhIiCDWZ
 c8vBDmg8ZhML2/x4NdOUKXcj9IiwmaOl6lyAW4hqHQTXCRYhX63XpXMasMSNypvUE7MWvFyt3yw
 tG+XVmOYeMM38Ry6dxcPjMdtC/zvbW5alXnOD6EtVKo/a1Yn03wUpWIIepf6Ly/TJrGwqxaumq9
 fC7jZMi7b1c48i8dB//Luqey2NRA22HLfq8/1XVzIoJx385hPIW1loRBZ9v3eLYEkCfBbT7tqzK
 +AduL4UytyldUbBTEyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXwj3jLYbhDwf0
 YbXiUtGn6Hs+s/Vuirj2WPDUCecKbW6ZzWwNjs2HbwwQG80SkdT3S8hxGFv5Br3QzItGpODaGWs
 CjXhVXr6R3ObRDHnXvjdQ3p1B50y5JI=
X-Proofpoint-GUID: NsaJc5frwDv20N7J3DahlFnOQrm82c2A
X-Proofpoint-ORIG-GUID: NsaJc5frwDv20N7J3DahlFnOQrm82c2A
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b340122 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=_VWdckZnzgO2wWap-vgA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290075

Besides its main supply the USB4604 has a separate input for its
internal core regulator, the VDDCOREREG pin. Boards can feed it from a
rail of its own: on the APQ8074 DragonBoard it comes from a 1.8 V PMIC
regulator, while the main supply is VPH_PWR. The binding only describes
the main supply, leaving no way to describe the core regulator input.

Add the vddcorereg supply for the USB4604.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/microchip,usb2514.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml b/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml
index cbff9a350857..51e70de25a9d 100644
--- a/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml
+++ b/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml
@@ -35,6 +35,9 @@ properties:
   vdda-supply:
     description: 3.3V analog power supply.
 
+  vddcorereg-supply:
+    description: Supply of the internal core regulator (VDDCOREREG pin).
+
   clocks:
     description: External 24MHz clock connected to the CLKIN pin.
     maxItems: 1
@@ -61,6 +64,15 @@ allOf:
     then:
       properties:
         vdda-supply: false
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: usb424,4604
+    then:
+      properties:
+        vddcorereg-supply: false
 
 unevaluatedProperties: false
 

-- 
2.47.3

