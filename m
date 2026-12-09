Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841124;
	b=LJ9Mxoo/pHghpwoJdt8dY0isoUh9SSH5hsefjlvEfuaMygmW9SMjoIVtL8o6/KH5njyq
	 fRwtiLaZlER2Ru7hZCBeJOh9FyMcJKGZHKO0wL3vM5Nx51PBNAyZsCMbA9zlsemYTUNgk
	 F5YjYQxVMrv6YHOWQJhqffIKEqe/df/SZ9d9apW+ax7lJosW3rd3VsrhDHmxLYZWLn2em
	 2vceOXUw6caF6H9BiE4raZz+FuYN94YZNBK+l3WR2lGpa+u0jhTpFASSoEKbm1jcLEkqb
	 3eWjoUy6epJbwhoB3x941rJ2bDLGT07CKWS8hYfP7CCtY/J+0lafT3QbhJyGhEYDcFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S6OjFC7jagKzr/D2S5kM3sCnhoU+VyfrAb9wtFjc0LY=;
	b=uDB9xWehp0LeQfDuL1SEBM3N7AJZii5WgRTjg5QMh1/gycTtT32H4v4wQxIExZyk4CpT
	 Sj1edM01HHTfmAfZARaLRjMKBkB+t/WCvfZ8jaw4OKRfhpTVHF1C+A94vmlJrZQiniSOR
	 JNqWeuJCdMhDOs9kiTI2AJTBpnegEl48taMDItqenZvJ/6Mns6kLjb4l/s0L5rhVeWYhk
	 m48qJk0PVg2HYJW43MbM4Zrox6Nc74YFCf/x4hCSUG95bdEFIjSxrLG2KyoRjMV5ge8gt
	 naBf8niQN//i7nUQzQBy/DAa59GvnbDdc4xjFOUxUK0zvokafx57cUq0i8fuu8q5z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtEZZ2fT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWVqLTGy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F1E606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 18:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtEZZ2fT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWVqLTGy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8Lj4513402
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 18:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=S6OjFC7jagKzr/D2S5kM3s
	CnhoU+VyfrAb9wtFjc0LY=; b=DtEZZ2fTv/VowBJPasj9Js0aOFkKJkfYCo1thg
	ti8+QTTnS9/oVoY35doysJkisoHkJ/X5XNXZhDWLbddtq2evA5stMNN96dZMI73o
	sbb8lJOuuvIy/Qm7M5e+HsFTfweE7BYvG+8kietEL2IitJ6Aip8IBKmO0ifT0GRs
	ZYiC3nMCT/UTS6WH87RoOHchy9P4jHZsEVEk89nw+njUKdSWWVUZmcQdYIfWt7+Z
	GfDIiT8+3mbZy/BPhIi6ginyiIeM2YPIjDy6cGmOmEWQ4gcuOs8v2RzObdLkXooZ
	gacQLiFGc2uvzoJj7Xb+9IljQATLG469ugKOAbSr9gxb8azg==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k03q9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 18:32:01 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4f327bb8235so1011307fac.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841121; x=1797445921; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S6OjFC7jagKzr/D2S5kM3sCnhoU+VyfrAb9wtFjc0LY=;
        b=LWVqLTGywJrtNa5cufGfTMUV5eqrlnLn5diiEN/2Hi03Kx+V8WF/TaligXfqeyLLXc
         csiQXu0H2U5mRyofxlOFfyNiNB17TDw670Fv7ASmOfY5cqf2YFeyVe+CZNAY3G9NmCp+
         hyx9U45v5FVvUuTMWjU1gBKQLv5HFrrcdcQwLNRQhUN7q6mKwLz8csBmorhU8cqoPxvm
         6fzU+FXlEb4ydvnFzgaw7qORbya2BTyvwUwC6V/VMOU1zRJQBscWT5t6kMzo3TNjYNxE
         adj6ZQfpRf3FJHrBBTOcyXUnP+7nGXphkPfO8Zl+unT0+ftGBWq7bkgqTxwisNxdphXk
         C8FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841121; x=1797445921;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S6OjFC7jagKzr/D2S5kM3sCnhoU+VyfrAb9wtFjc0LY=;
        b=CSxiV9A/v0kbBKBFAYquDRO3/MN/nfP5cki33MgjD2xcgZ9mwifmJfoiJcDKy31nB6
         QVP+7JtSX9kW6xJi2Pytm4easJHfVKuG1EwR1o1tFrQP/dfWDMWXeXo/4Rm3ORHXCLgV
         WuI1uBEG/SEwP4x+cqHR1QSXuogZFjefrTynx2jAHluch2Wi7VInMA1TmAgWQFpuxrWV
         vidHX55IljyyLGWgUVWVmU1mNcpMR9emvwnQ1ou5lJLX7PdAe1NWsTKzZJUPF3WZ6HlC
         CcT1hH6LN4Tx5Z8IMnNYMwgV0OVzDJnNpWc3ktxu3OHN2HpB2KZWNj3cAgNa1aPUITO0
         KvIQ==
X-Forwarded-Encrypted: i=1; AL+hErHh+Iwo/FoEY40Q5RO2/y75lboWVlbjODN2ownbw42jbmijsOl/kpt5tHUDNdUNJaBh1fbgUFzX2+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OCjWMSqQScvWjgnC66PasW9A4xdfpZaf+SHdNAWqjdcGFYeXA
	hqkicrTbRUTrMGHsabyZCa5HmPHgq2vuIOLUccYtseua8CnkR2jrQSoCiPDH24FvoufQg+m4+BB
	Ugws5gsPiPsXHiX5T1gQfnkmOXMEDX958B80ngwgYdh/9rhZeWjivAlD8Mc5YseM=
X-Gm-Gg: AZFdTZfSASg2XbMf6Y4p410hxOJFkl+dqQDbbYkNSleRkupu8t31CCiz0BQleU++QHe
	r3w7jeWqfG054bl8Vpj3lAd9Y7fY/7Vf8qTPjARoCIMP/Lb+sjhkmwl7sEk11g7QUJ5ZmBTSPZS
	4hCkngjOZIW6PoHZJbh4K42wJMla867YkvqOomKoxsIf+ExKCv35WX1qnZbjgVUyZTV+iDFE9d6
	yuKxI+Ggl22q/aZSfk75semGD6/LnpMxUj+OHNTgUq1LSzKWLNSUM+SGgjHIvUxc53YUD8Lb4+x
	hrZdxkCp/Nn4oblLZYIqLGkt+4MtWlwF/EI5eDWKsauAdc7E9Ei5GwhBcgCNil5D/jQ+2syt3I3
	+7VAMDefBFdAVgqL9yk/YmmiWlWy36JX9J5gYajKi5KYsroAr33F8dOMNrSZ604N+YMOUgg==
X-Received: by 2002:a05:6870:700d:b0:4bc:97d1:dfd5 with SMTP id 586e51a60fabf-4f515c2b19cmr2514270fac.57.1796841120855;
        Wed, 09 Dec 2026 10:32:00 -0800 (PST)
X-Received: by 2002:a05:6870:700d:b0:4bc:97d1:dfd5 with SMTP id 586e51a60fabf-4f515c2b19cmr2514239fac.57.1796841120350;
        Wed, 09 Dec 2026 10:32:00 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2475926fac.12.2026.12.09.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:31:59 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:31:58 -0600
Subject: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl
 properties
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
Message-Id: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eTKghQTIyMz3WRDM8PUZGNTUxMTcyWg8oKi1LTMCrBR0bEQfnF
 pUlZqcglIv1JtLQCkJQ7YbAAAAA==
X-Change-ID: 20261209-cypd4226-c161ec355447
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
        linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        kernel test robot <lkp@intel.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1954;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=LGMtVqTfOiEDpeadSEUIBCCswn5S89zrshduqYLdZFE=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrGZ6f5VRNrYfX+DaGchf2fZwMKTwMUmTIkKm1m
 ZGQjHF21naJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxmenxUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcUE5BAA2nRD6PUIvnU++OFPfK4lgoMvmdtjmBK0tZML3Hu
 4yuZSGBnnlEXLKh7Fj6aqD3O0iSUByhJE/EgvMoYVrNQtljO8GuYF11lxxksnK+oN4gCnh1zmqR
 GF1a9jUpV6CffBLOMClO3BnNcjEpUF8/afO8do/AP2it1u1gn2hnTWgGv/rrdEKu8FMYJjWu1qf
 +e2ngoz+jB9eTBT0WpLQqwd6lCQv8iFaJXfYh5ZsxSpUn1f5vAWilmR9McQ/UG6YHKBV1GAvnTA
 k447G39f+/aWy4rjTCV+/7+sEC4iRCCXFOLDONm9fI4NVq7HbVKGSOfobnU+DwJploGh+bPufqt
 4x038oj6clvDHn+/9cYi51ghwUVIYi2Q2k/KN/AzIdPja+1us3tVFhi6Tz4tWKC5IZGu6Is4+nf
 9Tn3POzIKmkqQe0cQrvwxt7fIyJN7am/qIrgx5UsR6UfoMJGwOVlZa6b0c4iR0590wHx/rpkYhG
 2UYrNGvdyaaKnSpkzg2XM5vqypcz2JRJKNIMPIsW0IXL9RWX33VbABMium3ph90bHPPszdogv3c
 +uCruGWdi1bkP25L/0sc6KRNHF25IDVKwjoSFkfqlOLBrBodHdES9RXlaE+cmXWE/cA9z06qm9w
 9vJSoVDmFGv7i8vB7SHGHQWJMOTsWIS5ToOF9yqGSuwg=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-GUID: aVup-JdJ9XVEk3HkgmM9lApZd5GjG1-d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX5V1ZbybTcMMq
 sKDRb8x2QZ2X4fQM8Fc8CQojCp04UNUYAMaDAwzcxhhczZfot/rp6fhMbNe4SYFDlN0pub3UpHE
 uwm8nZJ3S8AzQIjlFMUvbSOBs5Hqpi0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX6JpoiUxO1rHd
 u8Btcm9DSibi1aIjHI17+30MGnYNDHAiK/E2pLZkgCn8pgcZ6Kdwt0LQA79zn2GMfuc+Xfjbrqg
 Kk56RqatItMhmEUMA41Y+iz+U8dOPyi0bKARSRjVbvXuMnpS7vEmC/UU1cHClVPOrvT77rmcEKV
 8r4C0vBVAix541Oaf37SAI08a6CNIfDM2C8JTQ+pi/vYj12j/z89HpNfRImJ0rhnji6bmdnS4V7
 mNG//E87KPWH4TRQQmEL+eDyfL7jxc/cXw8ues4J218r0WJOntKJGPNdjf+U1Wy+jfS4tyqP2Kj
 lvwTXQogD89SrgF4T3IeTGqg28ER0aSFfbKBbguX1mkdEozxQN3BKtVoAMeJrtZ8YqmxePywBDj
 OlAJZ9arZM6Y524GKnVBiUdWbSE3UYwCmA5DFVzOAEazY9pnA4LKx399cXl7a0et8lVh9SaTcCq
 ve8OgWBsmnTjJhUdX/g==
X-Proofpoint-ORIG-GUID: aVup-JdJ9XVEk3HkgmM9lApZd5GjG1-d
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b199ea1 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=04zAYPQ4uGybO6ZsyMoA:9
 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090069

The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
to report "False schema does not allow" for the Arduino Monza
controller node. That node uses its default pinctrl state to
configure the host interrupt GPIO.

Drop the CYPD4226-specific prohibitions and the explicit pinctrl
declarations. Let the generic pinctrl consumer schema validate these
properties for all three compatibles.

Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cypd6229 support")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
index d923ef82ecfa..3bcd134ffcf9 100644
--- a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
+++ b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
@@ -46,15 +46,6 @@ properties:
       - "nvidia,gpu" for the NVIDIA RTX product series
       - "nvidia,jetson-agx-xavier" for the NVIDIA Jetson product series
 
-  pinctrl-0: true
-  pinctrl-1: true
-
-  pinctrl-names:
-    minItems: 1
-    items:
-      - const: default
-      - const: sleep
-
   wakeup-source:
     description: enable IRQ remote wakeup, see power/wakeup-source.txt
     type: boolean
@@ -86,9 +77,6 @@ allOf:
       properties:
         reg:
           const: 0x08
-        pinctrl-0: false
-        pinctrl-1: false
-        pinctrl-names: false
         wakeup-source: false
     else:
       properties:

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-cypd4226-c161ec355447

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

