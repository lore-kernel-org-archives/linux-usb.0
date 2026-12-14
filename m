Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263030;
	b=hFOGpAL3X/je57ofsCSz/VetZIPmffDNphYY2PqSZOteLSOsaBI6BxJdcnzD/ZzsFCER
	 uk5cTFAAhj3s5leZkbAwlVE0V+VoV+ffM6XUHHodOVr698COD3kPADcsOSKIO1dUzZC7D
	 GQeARgv5iFXH77V/ytiC578M+WY0bPxW4cCFPnmcdERY7kTTfjsrZCxos7/ibbow0y3xB
	 BFzI/TkaAuvYvh0kkZiO8n9A5jAyEY9SKUQ75UyQzPdzuLK0z7P6ZiCs8+RIbruIvISvV
	 oU6uvPPW7YiNLSVX6AgbuLKM2NZZGUQCTve3SFZxOzy9InpXdH4BC5hupMZ0HjB7KrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263030;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
	b=3z4xB4ccE00akp7Q5Nbsrkb/gBJ3WGBzBuWWUcXQbUludBOsZvpBZulNciUlrKvrUiIB
	 PqBeXQNb6cf8kUm84k20afIC0f/I8ILBXp58GoUGRuo4KK2E7HvC2+ksLyQjmFQ5MAlYN
	 mG7hAmmSCC3sHX9qBfvFKvK5zdhlpuyhtCI4ECP7CXZan16QXtksqwmqnjt8h/YHkq0M5
	 f6GOw+SllTDahKvhAiw5fADxkga765ukWzGNHaVkz79Du40ra1TEqKHzcgtOeSTLIm8ah
	 4AnRjGV+Ot63rkyiM5ktBfLK8p6+WdidGaauPm3v+bbGmTWIyojoRR5HRY7m29dEASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VJ/0EMvE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dii+LZ4N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7ED5606A330
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7ED5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJ/0EMvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dii+LZ4N
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk26c1530295
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=; b=VJ/0EMvE2LAjbexx
	C7d8SbzEYG9IXsd/YobsnHdeliXoX3pZDFwT5eVoKOtKnHeih3Kb9bCN6J8nP1Hc
	RbNIAUdGp4gWe8N3+pIX7vdjfn6PakkB49kwqhiI4XwCaN0knodvsmYBdrQHH0rW
	rTCKt80CJJDKdtQnCzlPSz42DhRnLjKRzdetG0aXS/XFDp76hdbHYFwe7bGVOVpG
	UJAPwIkVcybJqVowXDBPxwPIzJxYCusegJrf76wURn7zBRR3wx/Ku48vP8qT5NJC
	t1vioSscqglUzMHuDBUz5Hz2dbytBM2GaBlNw+UBk5szzi2X0umDjEN5og6yflm6
	pzhjNg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f92ng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:48 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a12a786133so2630063241.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263028; x=1797867828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
        b=dii+LZ4NOIr/KlfBr9ZzXyq+S3W0GGgcad8D+vRejsf4dmj1yVvXp6KvGc5a8Om4es
         zS3HMixIxfyh5ob4IkS4TJvBKNwcE+QqAO1FiiHroTKWb2OwM+zvss+XODGYC0XuJS2a
         5LwO+4s4vXx9P0Wl9TAESTpmESSwKHsbIrl/KHcqp+QBHaTVM18GllHoezZGETfuyzyS
         R/llvpKP9AGffEbEOx//0GMsuDhrKdXOBlx/8ug4kvNG0ZCqfN+eWwu8pK8Ni5BN5sMY
         HY/K3U+46yxupmDoyM7XGgOwcZtYDVzKVZcINd6GE8+xRKuJixafneNZCXhZkh5/H1c2
         6Vww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263028; x=1797867828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
        b=bq0M7fTygasTva5nx+nKe1zm4FjjcpPxviebvXMuGRh3F6owVgv+I/TH5BAm+t7e02
         ulVBth/i6XrYK8vrKnfnoxTMVtvgKFSH5Y6eq3TMecDsBiSiFTBInYpa/n5kv9lLZIdU
         yVkoPGSk+VQxIf8cuHCC/rSDiouijDqPToHTR7P5UAL3kEWGRDRsXJOmELmXIEhcyky7
         8w/butXRn80w+1XyFhSrTbTdW8ylQeySm1uraM8jNV+JtiMa1gQSNr0ZyW2uANT5X2tj
         5JbG5WBYkTtGrko9MRQsn2gjGk/ZoWR0B+U4toY8jE4y7ALRY5xXFFWoGDMUW/hXXoLa
         4PbQ==
X-Gm-Message-State: AB4q+uFHjsK1fIme2y5zSE02jwHzpbQu7ZybimNMn7u/tMVTYeBoRfh9
	jgLoKkwR7sP0MOjNOrJ950AnrA7Pfq1uegsqgwl4ULPBP/b2uhPhmatooGKOB6W3kNu38ntRCIf
	wESbagx3DnoZL5h5M1KI2XSPeuPZiVaE5aSphoxzN23VOiULdDEUq6Gb/4Jj9+h8=
X-Gm-Gg: AZFdTZeyahCKRs2OT1ejhU60M+omJyB6HwADCKRXnxl4IXsicJXUI8wyPhr2eBtX+NM
	SgmmUJaSpcKSTg+RLW7amKx9NNHEiGpANwXX0Dn8/mgGNDdf8ckB3YpR99bdgzHO1V/hPrW77V0
	uXqZ2lBA0NQ869lSSpfR3gQNTQWQRNxBKopKsTMQ7w17x96Vp0RRYfJAscd9eOlsDsm5Co8y1Ah
	aaUHohZwloJn7qoph9QytSrBfAAXvr+QXOxqd5+W2R2qsLDhEkdpv8btZ8HxGDUf4q5VJ3gGcpT
	G/Q7UtrDDGd5XeBiYxw/tWG8PacpIpyxyIP+X+N1IG4APWjxwWA6X49un7RROR897ARQcyUkQNz
	3Q83Zr/61wwTZrVjOWa3DTZ4Fqz2fCfG+xvHOjN/XOSh2FqBl9fHAdFeGwjU52xym4drtxMsui7
	j4LOrQHyOdPYKbxQ/7nBI4T3Ru2L+YNVeMoDy0If/7NjNCqkuD2eqkavauPKMMt9n04i9MXHtU/
	Q==
X-Received: by 2002:a05:6102:8098:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db8dc56eb3mr3478860137.3.1797263028152;
        Mon, 14 Dec 2026 07:43:48 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db8dc56eb3mr3478843137.3.1797263027697;
        Mon, 14 Dec 2026 07:43:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:40 +0100
Subject: [PATCH 2/2] dt-bindings: usb: qcom,snps-dwc3: document the Seca
 DWC3 controller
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
Message-Id: <20261214-seca-usb-v1-2-f96855d06256@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1440;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=DPU80/DciFup0KKvW4IevC+CdlQdQTiwCxKF20we9b8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tRvObfS0aJihukByc6GgckS4gP1pfZyrNs
 8jrk2H+1NqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 w0pGD/9+5K6JTDcR1sKvefwpFbGMQj8YySBY5oijDA7kJUptuCsiPrxFrAJYygsyOHMRGRkVZae
 Lnl7IL+R8TXwH2EvXa/RV5lmmdm4FZ/+debAvrdBEtdBwKjwEvzZ+fGlgWPqLH7RGaIaOR6nijk
 lyFs0C1j/pmVl9dhAoeigpVw+pnd43GbrykZoevXdHVZvDa+U3wIl3oqSP5NU8/1S52ZBx8ZgRt
 W52KwsJx42tMi8JPvKCKvthfSuFH3Lu1z6g43Lm1gEIFTwOaHUj6PqW3iiNlxq2PDQmzCLTLmm0
 64mM+LkWxqnjjRYDuxWbVwbiP6FDCv+344yzDYBFSg8xq3bG7ccbewR1FB6cun4nLxMfUthGOZo
 6Ztdx0o2QbyK/xUV7MyoNv0vl3i1QaniXGicW2SX1uCO/A6SYpA3zgfVQoZ/b5QCUDICtpYDLbH
 a+q/5EPq7q3GE15sUjB2cA9CM6Ltc3zhvAOsQ5KXKzsUeXD0384IUF+75R3tyqh+2vGUiz10TL5
 UujSpODVV5vjMLvw8qm86OIDM0Y6Y7KUi3Jto9LZDbxw2x8byUA5Y5AHzd4bq+tnHp4cLXlq4qh
 3St3hIb4dR86selc7BYqw+YK6ygOhAZFggeyN5eNF1tV7tb0XwskeMul1BN07lzOINQBsUjvRJ4
 Zh0MlKdXP9F9oNQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXxD4S1TMtfG2g
 yzsJQPbHebwIylb89qmt2DiI+IFlyL93+W+mcOVSEjF/hB2zy0H9ZPzbSdCF59zk5QX7a/ewiho
 ioipQpva4+H3EUcl3OySmTnMWKI+BCOiiTPSHxdqTfg7TVgmabTlbF1mquoLZfa4cL3WSvt+2w/
 IzZh7Fx5QYksdwr/Q3z4hInkhZ+k7lkUgC/2TuZTjoCHCW5RnF053eY7NqlyCgP9wYJW59faT2f
 Y9C1yjxp3CtHaf5Fpr3ux1DT270k2faZvomnvhr/L9SX5mEVd0jt5Py++bcr4JRF9cb/acUwBI8
 yAvVp3i8n5f4HFVNuoAwTcQiyJwZOOuvN6KAFMDtcKjbWvXlo98PflExmcqA0d++oHwPbm7GIvI
 1KlxE94Y+Am+/tRXh0AaBYcEC+zO9Te46omoQ47LKOdhmam0z7i+vCuE5KBY/tdZQc6mE5HUQS8
 vFP3++aRoXUAju7X6HA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXySAcCZfqmpuh
 WHpRoaap6ikxgi/l6PrvlAbAshMm4U/N7pYvqhmI/aW/I+MoqMdvvOYzEaqXgTAj5d5oQ31YH0a
 1Dx/lypK7y20fqoLzcMDBjCn8D//3C0=
X-Proofpoint-ORIG-GUID: RCD9y8oeE0VgCmhwar1Lwqwo0Em6u2wO
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b200eb4 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=icNAK8_sYGy6pKULCqkA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: RCD9y8oeE0VgCmhwar1Lwqwo0Em6u2wO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

Document the DWC3 USB controller on Qualcomm Seca. It's compatible with
the one on Nord.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c58548d2bdc5761d804abb41c7fe240c..895c409d65d3ba73c84d84e865491cb001cdf591 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -66,6 +66,7 @@ properties:
           - qcom,sdx55-dwc3
           - qcom,sdx65-dwc3
           - qcom,sdx75-dwc3
+          - qcom,seca-dwc3
           - qcom,shikra-dwc3
           - qcom,sm4250-dwc3
           - qcom,sm6115-dwc3
@@ -372,6 +373,7 @@ allOf:
               - qcom,sar2130p-dwc3
               - qcom,sc8180x-dwc3
               - qcom,sc8180x-dwc3-mp
+              - qcom,seca-dwc3
               - qcom,sm4250-dwc3
               - qcom,sm6115-dwc3
               - qcom,sm6125-dwc3
@@ -592,6 +594,7 @@ allOf:
               - qcom,sdx55-dwc3
               - qcom,sdx65-dwc3
               - qcom,sdx75-dwc3
+              - qcom,seca-dwc3
               - qcom,shikra-dwc3
               - qcom,sm6350-dwc3
               - qcom,sm6375-dwc3

-- 
2.47.3

