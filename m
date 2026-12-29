Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570275;
	b=tKg24P9PPx551kyeMzjXG94pPKWycPilPTPwMxFtZTlIjkOGHUkSC9o4E8uVUprjHhBV
	 qbCF3J4PnbSfoAvA/LZMqPR/qQzav3sJHUZoe2hNYJsN2wBXffxJ0RTLowSoe7mvqFGGD
	 owGcBeQMLhyOhU2DrBSYY5iKVb/DG6K6tGLOW3fWXuQCTqMRRCazsFj4n7f6L8D1B9u1x
	 wAiC9RimSF/np6N25rfD10Srk1YwyK6MDeKVE2qIpwraXd/3afqb5FMrHYEKjTDM3P7sn
	 fe3iTTvNX2YNpu7/HKVdbIpFtk5GjGOsbSz/m4wR0X8OiVj4Lb7dHQb2JVkrShoBK3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OjabaQLNejI3H5tNrrcbL348I19XRt5r1zW+7TQ13k8=;
	b=UnYLEvJuKLFvSky7X3u7cerqpHQ5ZbY1Olf9U0S3BieAYVmtJTZFIUKXGYlOs2dmrNlL
	 l2QNfhlbRhYdUWtQ2YLdAv3zy3HPCuHe0242Zw4iOkhWH/z8QtyY5xPEpUL4rTTdtYLyx
	 X7bMo9OQXeMhv2ToIPpIec2scts/XF+jIUzAgKvFv9I6qyLtd/+5Jj0zjzDPvtzKUBp45
	 0h55RrmdlJ3idTxom+rvev+OjlliMXDNzo8LXIYhUkjwiZ3wPna4s/O9C38/OlFQX8mQ6
	 3QiOjtD6428CdBiVgQ4lbfl+pJLq4XMhNXqzXnFXVC42a65DNtdHGDAB2EdLELrhRIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCd0UjuN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5Ktgfp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FB7606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCd0UjuN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5Ktgfp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBRTm2135713
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OjabaQLNejI3H5tNrrcbL3
	48I19XRt5r1zW+7TQ13k8=; b=DCd0UjuN48/bJ0qHxfuh01GboLe7c5Qm6wF4sw
	F/j0JzcveDixKKGg1JE843Ne2Xs2vic1ZZCtEtcxQ3BgP1pzz7OPSNtSDQt8+Eih
	HipKGLAYXxjP00YUWzu+6J9/mA2/Go86+vCH+Aw6zNE2vaUranaQ9oemn5j/DBom
	gO1c0jZVbS295fqQrhkQVFn2fvt5XvXAEfHIGicorwWuJQgVw61sRrCwBOBfxFv4
	HXmhvw3HJIp9UTB75pAt70EvToalES1NAWcGo+NXDa2aAUcLafB9yNiiY6qPWYDL
	g6pW/gs9UqX0BSkQPDRfgZRJNvzHz2BiQwJu7O1IB09aK1FQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstuu3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:51:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so1198563385a.2
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 10:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570273; x=1799175073; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjabaQLNejI3H5tNrrcbL348I19XRt5r1zW+7TQ13k8=;
        b=Jd5Ktgfpr2xIDmB+cOc5RlDIVlFu7FeitUUikLbmXZTbgilRaxwtDlChfr9n25N6A8
         GULTuS/F+sC3/tnnMF7uohNAVMAGj7jKNG6cDUaNrQXjXyelodi7LcBtI/FoLSesTlkt
         Vep60tsf2vaVGM0avS7xu0ERouBXgCRWZqe1jbsjSsmmLxcJEux7HQT6tfVNRLgEGj5j
         ZcNU6kDmVyW99MsKk5ZHEo+KvX1otiuq0FOSbYFkv4TvU7LHBipNWQg34k3NksZe2heM
         XMHjD97jlTAueQnKUU7BWBsQve6fFVCy1MRBIlWk1LwEzgW+L2DJvwEiF/B+91ZswOpl
         MkCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570273; x=1799175073;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjabaQLNejI3H5tNrrcbL348I19XRt5r1zW+7TQ13k8=;
        b=NSPeYF7Sr1mGcX41Jl9pNA4pII4lyPMSNiHmtaxlCWn0G7d0h1Bxa1yDLwAttxPw6x
         /5680LWVjaBxkiChPUC3FLK+Ae6mEFWp24lmxvhptgWBeXbBiev9RFefxf/kEK91oKgq
         Xf2XDAi6FfoyzlcBk9RS1pOO430eYjJEB4jRKLlIYyfUXymwgCH4zGEGhX1QNyolkn6n
         WA4pVH7P7Iu4/G4q3YvFCE7b0zKCD2WoY9mNaXN5l4MzCdrIwJ4KwEB5iNhYz+Jfguzh
         65iqhXElC5n/4qardx9LGjc0LZjKxiTerNrR8gPzu+220WhwisOIzCqMbEHOBeScTSDI
         gT2A==
X-Gm-Message-State: AB4q+uFCZM8KLbFbkUAn/EZebjrj0i0O/J5MlI8jWDXojFjIw09jut1M
	apvrMYL0DdF2cvNa2jVjXrx3aG1koqXcoS5BD5bIpWDod2pbYVYpEMWbG1j3Ri+Y/9rQXuCDzcv
	mvowiyCpFNwKlIOk+ZXL5P55mS07umDe2r9PT9Zx4zk7WcqcnFSLGk5J9NB6MD0s=
X-Gm-Gg: AZFdTZfYbvJ+y+Lp2i3iHEHzHVZ/R26XHZCxVB+j3r2De30SDbWFsyFRY/iKcXhjlF7
	zdvftLMq7iAvR1SMaoD1N/Akvi5YwkHFWWPBz+NAp7LG7Xz/9gBfVgPEqwd7scK2zEAG1ecJBtR
	HotxKMTx8TRLI93/otkwAyauoQG3IINwFYiqdNDqlA7JIPbZZ68BDaTvWpAoGTVC41KfVaJJsv3
	/MbNyKLIg1bZJiu53OHjyLbCmbJjG8MMx5/k23L05rD4TC/sPOc1yLwvfirCTT4Am7Dq1eB/zeN
	vAOrO0UW2gTZoVhQz+ECMw64s9xKbBMwuT5i7BLdz9wjveCWS4IDXalIAT7DZS8+fAAs4tpL3CQ
	vtX53CwkHxLMw4HlJUPDiENW4Pov+S9mJqsQUadNSp5+7uTcwdMVKnNtq1vmmRjzh4HMiVjZ7jr
	3aCg12zFeO/rC9DqzOueUhK2IdB3f8r6KY0UqwkLJGBh/HyWZ6hKDNUnoC6BHQAk0yYZQBBr7o
X-Received: by 2002:a05:620a:2683:b0:958:3e06:daf with SMTP id af79cd13be357-9583e061090mr3676065285a.36.1798570272760;
        Tue, 29 Dec 2026 10:51:12 -0800 (PST)
X-Received: by 2002:a05:620a:2683:b0:958:3e06:daf with SMTP id af79cd13be357-9583e061090mr3676060985a.36.1798570272292;
        Tue, 29 Dec 2026 10:51:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0aba8sm5717929e87.60.2026.12.29.10.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:51:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] usb: misc: onboard_usb_dev: describe the USB4604 core
 regulator supply
Date: Tue, 29 Dec 2026 20:50:59 +0200
Message-Id: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABQBNGsC/yXMTQqDMBBA4avIrB2IIfh3FXFh4thOKRoyRlqCd
 ze2y2/xXgKhwCTQFwkCHSy8rRlVWYB7TuuDkOds0ErXldYdRrGmVgbdFgglev/+oqO2VbNplsZ
 2kEsfaOHP7zqMf0u0L3L7vYLzvACAmfc0dwAAAA==
X-Change-ID: 20261229-usb4604-core-supply-ce880d47f7b9
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=910;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=gkBNxLYI4wfFLFkuWbzgg6dEhsbYgP0esvzPIhUgK6Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNAEXzzlUl86F4NrpCPWFkJEbEc/xznm2h027m
 JXvXrikyriJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazQBFwAKCRCLPIo+Aiko
 1Sx/B/0V+242eAgy+Od1GczWe8JgGb7qzGDt2ivdg6MHmF0rqpPj0f1pONZlqS/NLO1WaVSrNUX
 vhEk8mmIfJfumRpSUr5Db7oKLJSzx6fFUAyhW9yXiEgYkRxqwyB24pC/SyGHC7OF7DsJXc/qr84
 D6qxwKRj5vDh45Y+kBVfzo7owIorywImZoUZncdsMtSHjPaMsd6nnIQxjV/Q0ntSMY4jpkMOide
 ZGeOF0BdknYIVc2mWE5VvYglTro5hdzRqYxVgNbxrmYuPU2eeK3tVGUFzOIvl2C578h13qoCE4B
 TzVwtw4dr559oklPbQbSwUexpjC6rDocZcSeOm5V++el+Mg1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX1TI6W4NpukGB
 UTkeLlYKgXT7DYwaSO/uz0zaFZwx/AM5j3+4aUYOnKWcUIKcNq8JTxOcH1mffDKalPQz5alBJGY
 FRpox3tRkmUd9n3qM/FYevJuKER3C6g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX3dERo7WaVvAL
 T4Nj3ci/1vrhqH10eYahEzALxFGA0KMajJgEYsSzcbP8RkHvZ1oI/JHx7qPN8YyKA/yx7EwG0kS
 kiqV4Bykd9PCCreygfevAzhjT2oI2iJQR/zp2Up/Yk50Ces1MKs2A7V+u7LG7BMommuYQnqfWMd
 mcz+/0TC6mox1K+X8clevLHjBIVrZ1l+QkYvn/+sM7vje6GnefCDLQOdbWAsBUhS/lhJkmse6Vn
 UizbLHwICNmU0JMIcgy1QxL4Mw8EuENDOWuuG+IBXwsQiZlInJqy2mmsOSBz+ZQ0v8gyshaiqHH
 TOZa9TcTXbPlbvVPOp+4ggb4vR+dcL3X8T/zP3g0quUIbomJoAPKBCEG4tBrYK2SHBMVhXYWkLf
 QK22FaVFW1ns4M3y6lF2/GbZBhYbL3ZMr47YN396I9uz3UN0CkIKKq4oUs3PPVgFvk0vdboxBDM
 EWE2ajBU/OVN+sxbwBA==
X-Proofpoint-ORIG-GUID: jx-j852nwrYa1CYMwfx2vkGCk4kB3ZZX
X-Proofpoint-GUID: jx-j852nwrYa1CYMwfx2vkGCk4kB3ZZX
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b340121 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=OdUm87YX8kgDLwHM-4oA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

The USB4604 HSIC hub has a separate input for its internal core
regulator (VDDCOREREG). On the APQ8074 DragonBoard it is fed from a
1.8 V PMIC rail, while the main supply of the hub comes from VPH_PWR.
Describe that supply in the bindings and enable it in the onboard USB
device driver.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      dt-bindings: usb: microchip,usb2514: add the USB4604 core supply
      usb: misc: onboard_usb_dev: enable the USB4604 core regulator supply

 Documentation/devicetree/bindings/usb/microchip,usb2514.yaml | 12 ++++++++++++
 drivers/usb/misc/onboard_usb_dev.h                           |  4 ++--
 2 files changed, 14 insertions(+), 2 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261229-usb4604-core-supply-ce880d47f7b9

Best regards,
--  
With best wishes
Dmitry

