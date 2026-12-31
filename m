Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728849;
	b=y8hhVpmuuyAOzKJuzHn0dsgc5DROGYt1jUWPYB1F1n2fDWw5c7bdR2bkpRcLFCEUb7vS
	 LcmdM+e7QpJnf6AJM7J0JSb+XPPZ7L3Wx8f6U/MIOPtJmF8/fHoVUqZ7wLoYWQ3dppOea
	 /+yqlE657r7TkTS1hfAAzzZgCxhcJobOYVSxMt0KpHWIyl9BxOEYLHUp6Wsf4kgxpxDal
	 GqD5P5+u6+o+qWZ/zNrH6kb+ESRussZiEm9+BeeJi+LREW8etpkE9J00NZ7URbAOw7Vqj
	 xEzoBHaNnW3wXN9226CrgOvclGho9lXsk2JvWs/yjLNMgZSqk6eJE7VIfGivix+eshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
	b=pMdMHBs0lwZDjEZmCqUfI3JHDtzcPhHDaUOF8dFtJGW3oLxEerjyuR8pqa5CsVbEW0c6
	 POLLaitld9KhZ4JfxvajvBVt47uHF+PN0xv7wq3ZxkUyuxtxL8enZvOijsKkM2OQek3/o
	 WfsSXTz4zK5Aj1Uk3bMruTPe+WGp16jnmZNGwpgTbfuh3V4LnG9Rpp948TJel6Cn4iaB6
	 1mTrWOHXidbE3CU0eL42cX320ScaOVCYz/p7/AyTKdeOfumsgnektSmIQU3sFwETOAjPy
	 yTaCvd14QYaOW74qN/PMJ/c62uxo7MjsndXobyjKQGaOC5OwHPqWgsl+S2gN435ujqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0loL57z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVlAiMo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E57A606A685
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E57A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0loL57z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epVlAiMo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgAjW1994837
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=; b=l0loL57zyO1/KMa3
	k6CjcOTu73k1UJagRu2iF6hxpJy8Y+ZstDYb/aBbkxjaFj7pPh0RlZBFVRF5Ou1m
	WfuaTneJ1K4Ji7QZbVYLXaIDL6chvb/bQNZck26WttSBOazW+Ygz6eYJPdmZgAy6
	vi/DiwSVQ1HaOzsf0MVP1iRVYQJHH39QIC1RLElwAcuN1/66Moriys3SWJXo0oUb
	iTgMQWQqWYM2F8+1Rl3KUtAoHRWOWZEGOBXar0z61mH2I2o9trb2SQnEqjlWpMsd
	DuXqcQpYnKS+lh8iPKl5kgfodiSY3+fqdZvpdbyzs6MEL+O3iZh2jp41ON7a/Wpt
	RQDwhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3b4hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:07 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so1564485985a.3
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 06:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728847; x=1799333647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
        b=epVlAiMotjacIYU3BGkqQuFm37wV5ideCLRbJevoM229HOoaCIJn8HZl66z186Qab8
         b0JMDIcp4XcnUIADmrOsW+Bt8USspJPSQ6NpOIDRgHy7M4zZddJDUg2bIeWeSFDlnrxT
         bZRf+y9IFK8SQRZ6UCNX5DgzyrUWY9PWH4DY2q246YJSGb8oIJzq4bfNZl9tqZlTknVO
         ZNflDdn90inFP09SbpzdQ3fL7aypTnTGw1dGyUmiEacLlpJShIyortMGHpRrfFezTgxQ
         54ni0aU9Q5Pt+imZhEqhfcy0rWc06gNGRKr98imTIWAFJwR+8VJIJNBqlCWl/qhhyNPX
         wsoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728847; x=1799333647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFVNxqo86HL5hWOS5YCiUV0laHeglxve8MjtPlLg7ic=;
        b=iwRTmNePnomyckAhaHkIXX5EU2kjNJAkUVEoObaS+GNqzpAL94/xiKhZSKRfSqHTem
         tLCq1Hl8OG39FAyGlZKShyWBQWw7YknVxgKHbCBtJ+BHpVL7FSPLDBa2hgelb27Cc/bK
         tWQR/2amnGqlEOsDO155DDrU3RgHHGtGhE3ewfwlOWHYgz7I1peU/Uf7Hq3gbLtcbLot
         ln8Y6KulEd5Izuyiaho8FLPqPBBER68Vq1ipFX9a89zdbdK+oiyL431SYeDXJ1MWbfvB
         82VPESwcKzMms0PAj80db3Kj/OLX+MRWFGOmRz9+dwDlbUHmLINj1j8+7/QKHvx8gmil
         e+YQ==
X-Gm-Message-State: AB4q+uEAsZER6vdUzFOk6NhMFiuiGEoPXJ9QSE21f6EXflwzgTNHjNht
	N/AcW4oNljmOlbQmSkoFD7xFK3ETpvr8VYM43L/3+zf+22aluWS796XH5Iip3CsR4IL+unHgIXh
	KY70rQkpWll90kaA6xtV+sNAHDHAAsY5o6AK433r1MBuzcClQTArnR7c27ogrIf8=
X-Gm-Gg: AZFdTZdBp/UFm9rnlBI9epVwEfEXCf2PI+rREBgyBQ0jsG+e8JcyOOYWpLsD9h5VXCK
	ZLMvmP4hoUz85O7tstPweXVWosmIG+HKVztkLAzGPkU/vFrAANlQfs1xq9igLLX1tNXkE4vaieP
	bFYkNIXXnJSU/XTdI3viCki4Mv98mfzVha0VbctSfjNG929xeNrbQQtpO92jplGY3DM4A/uDcyW
	BjiWr2UNXXblT+2tDBWKcp44Obmw48ycejlLzBJ+jayrP/rSH3Azmu8uC3oJzQcWatNBNiWNbqX
	NxzmzjeycBFJWkJ1IktU9b2q4SENR4nlA+7JQtJwaq0uGCqQ5GkBMvb+Ruhhb+/dPLznnvaWOt6
	s5rm5a6JhgJaRCbSldQ0THTFUa6qmqAHPL+02649kqPjY6O+npoi1B2wyI0lDf6PM5C2yyvf//L
	AnHlXKUMXSykgYSGNg7mrqnyBckgyCmc6TQn6e9FZjnwEHAiSYJDA2Y+WFOHREip+/NEly1PqJ
X-Received: by 2002:a05:620a:46aa:b0:93f:18ba:bf78 with SMTP id af79cd13be357-9562d278ec8mr5827613185a.69.1798728846852;
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
X-Received: by 2002:a05:620a:46aa:b0:93f:18ba:bf78 with SMTP id af79cd13be357-9562d278ec8mr5827607285a.69.1798728846257;
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:52 +0200
Subject: [PATCH v3 2/4] dt-bindings: usb: ci-hdrc-usb2: allow required-opps
 on qcom controllers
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-2-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1266;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nBh+Kw/xKV37u49LxpamrQlEjs7sohb5dbqkIPMgXp8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyG3elHqvU8M1KymWZlpoTXgI+50UyYNS9oM
 Fbct3L/PvmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZshgAKCRCLPIo+Aiko
 1SIcB/wPrUw004FPR9/XRDWo/VChwwXmCsr8lpr56o7JUZJ07T+ZfJXG98o18/1obrG/jaZRy4d
 oTHuWTSx80aYRGRtW6HzNVdjq5XvhgZc2gnlHIHYdhkvxThEynDTNUYRNtx69uc8BgcT8l+WCYR
 6+mwf0LdsetvS/yL+RnILJAY5O3jGXNN+M3d9kZdiT5TOpS8PtbuuqkliiIMjJwXhyxKKUHr+KB
 AsmtG53lIpnAgSHi6Aq9zutRBb4+SFOKXk0m/3WWcQIjilr8GFcfMH2Qd/6HmHqg7CwihOTNdHB
 e2r0HTQU7HY4XDYXu+1Hpl4OF64UK3+HQfULAxiORwxRcqCt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b366c8f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Ug16xfdrUYmxLGc8ajIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX0raD/P8YRS4o
 j+mVkyXEJxi1r2SwxIqhhk4rq4l35CnmEqxm68YlfnM4wEQwqBv8KQi9abuJ9Mtkujt/0ygZPP3
 6t+QPT49f8yN4I9FxfO/cbzwConXeNQ=
X-Proofpoint-ORIG-GUID: _xE_dVwqxLTWxXhfoo6CjCwYn9V_RtaS
X-Proofpoint-GUID: _xE_dVwqxLTWxXhfoo6CjCwYn9V_RtaS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX+zr3UBkfwUj1
 UVKZe9atzKaXDh2AACkjS3o0DIlDJ2/dbp2cK2wzuycb/WhVIT1Hgd/1YFq6SXBwDw41s14/wAi
 Hjcv6Ezsvd8H7Hce89EOySNiftlvoR7AcAtY5VUFpB/5rD+dJ0baFeiIZdYWGSqtoaLNCKR6ObA
 sb5zk0CV2J1DbayV97TM04bpJLUd7AwzTbTe9DBFABWLphOjWcGzAKfK4n7+YIagyInrwLXtDhq
 Mf69TaaCJYwYxFE1N2wdq+8hI07XbmpF5jQo9DDhsl5BrtorV2o1nAogUTfXUXkSXNw1AVNBft8
 cT6kyHtLGmsDiz3bDHHfNvJtxRPLQAasOpdqrq/lVdDzp96sRpNdxdMobqnIIIXf1ubZTliQSP6
 9fl4Qy54YitVHw4CWZKmzm2kphEhGRNUqYr9FSEoNIeBB/L7sCs9HrCTndVBx6mVZ1NoI0HbWqn
 dLTUXw9cn3IFlxVEEuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

The HSIC instances of the Qualcomm chipidea controllers require the
VDDCX corner at nominal or above while operating (the vendor kernel
votes the corner from its HSIC host driver). Allow a required-opps
entry so the corner requirement can be expressed on the power domain.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 54c8fd070b12..1d100fe82012 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -55,6 +55,9 @@ properties:
     description: A phandle to the OPP table containing the performance states.
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  required-opps:
+    maxItems: 1
+
   phy-select:
     description:
       Phandler of TCSR node with two argument that indicate register
@@ -115,6 +118,7 @@ allOf:
           maxItems: 2
         clock-names:
           maxItems: 2
+        required-opps: false
         ulpi: false
 
 unevaluatedProperties: false

-- 
2.47.3

