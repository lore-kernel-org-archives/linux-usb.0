Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360712;
	b=iqghU6NHITngzZ9af2l0x+Z1B4Z6LAsM/BLyWavJTihll98REa0E2HHZAOkGYK6M5s+s
	 e9qlMFQjzz27QPXAAGd5UGq6E/cDi+H/I8JPTq8gc7H8mZVVg6OpxjpydOiEQ0EcdHfrd
	 gCmKTf2NuQ7m4A3l3xAhF+7sE9MrKuwYX5/ZsV6ixLQEd2vu75mIea1dvMaNxT+8w/xr9
	 CHP3ADLFxoUXhFv8wtNg+tTLy1Ve4/N1VUaQx9o6DfADKC4AzsrymY+fdHIjSyCXusX6q
	 ThPJStIw7LIbYEMKl+POMx2SwUVmI+3sBhteXeMS5Zq/mlt9G+4oeKTjlwQScRK9AEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
	b=36e9PPfu7DmICosgXUDXyRGCg5hHgWSqUBgQPo86jLmdjJEC/Zs0iRgPq5lp4T/9SOOg
	 emL/02t9cOQBeqipP7Bm6PKFx4APu1p1ckjqwQ0JLaspT+T1NfXXLetc5xBODypuC4KLi
	 bN4fT50T3ZIJW+GfjdjSvpGOz+oMSefOdtKCZbx0JDBqI6usLGV+m+RI9+gCsSQeLLI1W
	 e4Y9eCbJVPzn+tdYhuifhCqVr6JoRm38BmmXwm7IrEuYmR59SJ9Q+NSg4tteTp+VtI9p5
	 wHb/FvvbgAwoPVtanw5pbTXaPFjiVLtWgWrXTVDrtmmQun9+VO/W+jDZbk4jjgbGM8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA957606A32D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA957606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3vCsuJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EprRfkk3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdWK3730655
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=; b=b3vCsuJEmI2+aajC
	ljVNjAC2GWM5vs0wC0urx6UTdyIjbkpuhzMxRTk8tMpHGB24uh0Ec1pJdLwgbLkA
	Cr7ARo3WqoMYR56DG5Pp1B91X9CsS+pinojgdF3AG4BrM3iylbuKucJHh3IczZUj
	jjdDB5ghx0cBzPYAYjqsvXP5G0D31UiNgslgek9sVnVGerIiSuPEg0jWI4RQ27Ru
	OEnc8GqWOucBDFPjHiW/MEBRJDr7rLHGfMIcj5OCT0ShNnth2HWjrQxlv1LgBvR9
	QucIr3KscbkNY8drQU5LqS24BLKd7rWj7mJCc2vpJhvMDtHMG5LEdBdZqyefUYqa
	N9SghQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso13633111cf.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360710; x=1797965510; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=EprRfkk3uC41Fn4HPS+ZBzvvrW9LzV+JaKJE8RPJIjMRCQBTloxe9NPHBeaPYIKcox
         X01/SWtn7FiR3MK8N2h59YK89jGukrrFaRdnljze/DmV/Dc3b6mvaQNbBX3l5KsKXF+z
         DhCRz/3Sdy6pMb4e8IRKx91LMXkq1rghvrhN5q0odekJmq9N1wDNsiUezuzAgo1cN51c
         EN2zlMw2A+4JEp5ulFBYoboOrDtEB/Qa4ziFAM407euWH410NmOmGhAoWWLwoXfRDKCv
         iQv1Cmyhvk/K4m6yMWoMrINkaykA5yPLzHjUtx62edIonrTsN96vbvpCUfNDBYRKflzE
         QvEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360710; x=1797965510;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSMEUtEHZHKVHkGl3/ggDXNXPk2+/7wuQ7BCB6W+qWc=;
        b=hZBfOH0rPaRuAojg2ANo4/ylGxXVXm35QXczdkIo5LdGgxftoTNkkujZ99GIUhVO4L
         ILWFT0HKf+cuCmVeh77Abs/kgEFPDZtj/US9ul3C1UIMXA1Qzr5BIM1oifBo/ubNBN4B
         vLG48QyblNzQERf1X7RpJOO5E4ZjqhePMjJTL1zXj9y4cfuCuGNF93olvMA6EjgVVZB8
         shpMMs9QQIM9AziCXakYanmVaMymZS1n9VlIgESYvhKRUrUtOpj8x9XDV19ALJLCq2sP
         h3FDfy/YNP8tLsosLsTjG4EktA3/r1os8mwPm4sTeeuibXQUDtF1Y8lmFMv2pcsWg8Pu
         n2jg==
X-Forwarded-Encrypted: i=1; AL+hErHJ7EDpeat3qBHtc5pW6nZ931tBs+DrwiVWEesBlnrF8Tj+8FBEIwaiI9F2czOQbJvkOCGuPjOzT/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyrUSy50RYFnHauvlCRvctCXrxcemrLgFgWNfs24uFGSU5Xg2i
	GR1nN/zr8e8I1qmWmZ1Lvu7SjbTeIIqYF0C8ilili3NFsHWj64D/vvk1kZI5bIWQ87Vx1RCLx96
	OGVXLcwJAOsJSpBVfqbefcMQxkeccHgW60zg2U4DS0+FfaYoYBwniRVK2o5KmGng=
X-Gm-Gg: AZFdTZf8YRtYjeicxLAfXtQcq7grabeTPEYxnbJEVRG/sUFmn6mEZU81o+XvsYj42Mf
	J1ORhj2Wfr+8H6bN7Q2DX9yoSop/qNwzua0sPNcyDB0/hgmBXIBg0VSSXeAvWPqy7+3u5Um8Ut3
	2sbiVatHdr3wy3QOfGXL+WnZL4jvOZtlodllCx0U5pkrUFNBHra3Z2iwqqBEIf1CLusfwo+i2fX
	04o9trxcVX0G+nwV5ILhgQeWpmWrFaM0KE16JoLD1ewo+plXZMNbbhQIO37c+m64GPB7urH7KcP
	oQwj9djGqrvFcdCmQMULHgLgjH1VF/XDp8qN+I5gpgZFkcx/OWg3dGpJXf+HqrZF6+u0xRRuXqX
	PrqWHJry128Eke5N3JvYXcLFch2xAyAUscL+4ovUL8f3d5J3lc1dalk7Ahiz7s9irfOY8he/Diy
	lPj20f0PH6BDuRzoo4EaevDvf3e1CqHtIinbeLkNBbYn3uCxQcGCMl1Mhoo4OkRJplPpjfxVHb
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5797241cf.61.1797360709970;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
X-Received: by 2002:ac8:59d1:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-5603dd159aemr5796621cf.61.1797360709449;
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:39 +0200
Subject: [PATCH v2 2/8] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261215-msm8974-usb-hsic-v2-2-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=T3Q4UzrBWATEwGqI/fNhi7I7WbtxK2ZrYcEfdqEhk6M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8KdsVewaJncqGXSx/ZPegOhPH9uGCFEmOF
 +Kz6B/QI1KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1T2aB/43sB0U/KcSkV5VtvrhNjX+KO71WpzTFWUayI8FVgWJwhPNwl8TDLT/WV/697FMP+yXgbm
 kqYiVbje8PqfIoY5gPkNFKrnJe7Pbt8HEnaUAg0OkYt9sQ7pjZgVnTRhzTyAoYDNSTr8QRZA/8M
 0wa1NGcsLYE+3KjjSCUz6nkAQFQ1SOaluJc1W3joqLeyMdOYYfcUFYuOdMKPA1+kw6W7QSXqpN1
 7L3DNS4eo953nTQGj2P9OL1ddTQqyLzZdxDyEqcz1uP6PaM8IOFJ0sPCRodVZ1kEuw849jasydz
 y45227Epzch8TbJ340ta1J5q8WyV5MQlIC7a75DeM2NH1AFq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7MjrkjNrskjn
 76ciyKve3tqx2fpA0ZaI22FMQ4Ewz/t0s+M2YBpaMjmShGtEQupqzwq8JGU1OjCPTYZq8vU8DUt
 Z681wmchE0c6fukxAVhWnGeqYi+U9kE=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c47 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 4ta4svtVgzPP3AJyB3naHUkqoQ7p0LLZ
X-Proofpoint-GUID: 4ta4svtVgzPP3AJyB3naHUkqoQ7p0LLZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX3rLhMfr2ZiCA
 JjaVdVHjCOKQtz0PHWB6lcjbC84qVbQr0mHZ/PpmBH0GZMQafhj2cmhCpm8aHUoFd1ogs8yZaat
 Hdp/EQzU5IEL40b5gqGiyAw7gQUh4CmV5E6Eqqm3l/d9XuQXqyHfryzwHVne0TVGer384ps3H40
 3R//6GDo8gki9yKKc96fNigiShPz6nzVzBcxBmQObYkRdduVlnvJAuRffG1CozgYS4kIqvYdF0I
 6CY0Yo0PxuCKfYH/0J6NddTpMQa1iRwV8Xh0cx6S9ruci1CrpWZO/3Yy7jiGxzVmc4Wt93i4qOi
 4vYJlMsXKu0FduJxNm2vUJF7hVCJ3/w2TB46KkoIjfETkX07BqblABFFPwBhFoSrE2GA6i81hP+
 au8u3qlqwMAViY64whKeYRwdRFtNLi/vDb6BHMl58G3pP94tCpVWCKWefevMB9v2C0gwyBph9D0
 T1EuQ7iyDKMuDDe3Nxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

