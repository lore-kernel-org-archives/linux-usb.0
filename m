Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360320;
	b=ojpRr6DSUoiTqk6OG46hvmfRAjSV7IeWj2WGHqLP3+dYdjkkRnNXKhAq5ftFcaJVlJAv
	 +fqZBSysuh95kht+/Vp5VrmbnFDqqV5kwVXaZaq9tee2D4yBH62JECgYTr1yIhyXXNVmi
	 0PC7QhDol826aKK1eIDRpudz0sT1NLDSot2czDp7hxz3WXCL2b3YjPEr41baqYYW5k+5g
	 54vT1JTA4njTdrN+Nk5kZJg/gVshbmw8pmgpfeUws+6xajNee7N4zqROjfk87DzaFj9MG
	 DEutmlKFfI3CBR4rwClkb4Sp0jcKGg19QQadUTrlVUI2EE2vqITKUlWd8qh/aJJGuBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
	b=C+buUxTF7h7YuohpmMmhW8MhpHYqFnxK3vXuINgjfJyZ2pfzi+g255TN71cr72H0IUU+
	 nw5jR8UqBMWDk4lWFHz7sYmeHPyhJv/aTZtHCNT/xn/PcSTuZsoVVQr7tBq7IMtGlQLh3
	 yuIeYB8TXh0wGwitaYDERMAgNYiApYQjw0w5Wvk22fpF8xS+i0P9xvaARzeR52AHa1wU4
	 88KTz0LcPqqhihaaHVLbzfNDh53sdnh3KEAFH8LupSQAurIXvCNbHdrIe9LyVSOz5G5uT
	 iQhmqU8m80XnaQstVBfEX0wzmDEWHWb9X4t7Auf6J/kHVuZuUvIDSYOGMiwx/XfnQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duPFiTZW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fblPw9FH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED82606A331
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED82606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duPFiTZW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fblPw9FH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwqb63144671
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=; b=duPFiTZW/8Lcrffh
	XD+XEdUlDSh/dHVZTeXftDiwMRGQ40gefJFd3QaRCU6ldmQHpUUnkBhVSYYbWZVh
	BoLpj638Jp/mC7CKaczHQs/D/XkvXG2ChWvfWQcFPxrrhnOJyZT6oKJvZOiypY3U
	iUHz0mxIiHmA1E+biY/jQf+gooxkt8lraKhYatxDu+UFqzJsed+XhSMlTDYMa6gl
	ebMhzcE6DSOnbapGtEA7NJ9Oc3PV9lpyNU/dGrgrnmeVR/Cj1BHGXQvU0k4kd0BN
	WmyxTSYcJEIXtBUiBofwHmEsmgLkiODsatmj5wQpCF6nvF8cW6Fl8cQlG4mkuyK+
	RJLjeQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma34tj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so20523061cf.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360318; x=1797965118; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
        b=fblPw9FHBba3Xox1IDvs0IXOIMHJlATg3oqKaNoPdAto/XJ9zwKkj5rQIN9S6l+FLm
         0IgtIyuA68iW0hF1pfRpemCLqSQwtaMuX+PPWjUC96LBM0Vv4HrKqPXE/pZ7nUP4Psuf
         /sb/BSMwGsdDJmO1SxexzmDQZPfJmyJ2beK4rHyy1mz0roXiHb/Mj+ZPlSM3UH5Ja1zn
         CJT8NMpI5sb5hA2+OthCc4ng5NYnNnp3BHGIG/6AY+fLRtvhAx0lTT4EGXdmCXNmsT2K
         D4ysaGA1bcg50o2th+8FExPCe3jr9yFBeLh7Bw0DGRcpl5KdlpuQ5x8s/ZdOtkoiqnDJ
         UMag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360318; x=1797965118;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
        b=k9ylkGKR22hX2VTSUDgevCgdHhtJirTKWFgLvfehX+i067aZzWwKlXh8uTU0J4Wavq
         1lmh8B5BfAPDjvd0MY9ce3qMQlFTtRNKCHtUCOF3jh0CmQE94AHrjxcCpGXZ6877YRWw
         7ew02U/sijcuhLaalEIlXjZISB82EE1mCxriw8jPr87Au9CLAm7RNr3FAYYnJYT1uS6h
         6qTRbwQuJFUMfUAP7QE2qP6T4zHolF6u8b08qnB6iWXKAQ+LbpulhVzt/2euWKZLR60w
         IjXRYObJcG/AEy7NoOs2jJenIrJrWYWdXuY3Xf5m9mnt7V0zi8OgcLTLkMaftpHnI/jc
         bGqA==
X-Gm-Message-State: AB4q+uHvWeeIg/7sEMLBiKWq06+TyCavoCoDPCTNWeEcwb/xDUszuFIi
	sMjeHv+pd+9se8DcBKVatt6XYMpwf9wB+QC3AAxL/QkpSC8djulXGsc9H2kp1CrbrgDVQ9vEgvQ
	6Oybhmnj5UxcbSoWiShMIOFnI9u0guvhdbw3iqA/R589J69Q8fJ3lbr99DTtCv1w=
X-Gm-Gg: AZFdTZf3Luvj9tolB5sivoQ2NeVlz9z9abnskW1eSPp+rYXBu8aOYxFcNNitfPsmGXT
	q42Dd62EZUz7Q8Ml62CdZotoCPeI9N7D68L/yznkwRsJq2BZ3IGaJv+nM9zSwEU3a/JcJl6EsYq
	McO/LKAggi+IPDh+dEah5CE9KxG3vpoOZLuuF/nTqsXQuga0oLAc4nAcfF0HO9K3AaMaF7RdEW0
	Z2xTZHkXCPFW1cowvWNPyhvzEnsNfk56GlW8NxRXfvX/ESXjrtlYke+9SStTZK+CukGPfbz09p/
	wD1M8Q5wpoROefIkkToL9Jj4Q7JWHpJS6WCgPOiue2inm6wi8AFKP4Ngp0ZWLAssnH9uJ+A/TYu
	/7RWL0PaNaHfNtiHD1HWzRmcxQlk5Sx/oPrlntvkxwLHDoyd/xJI7eWI6lumohpyPzfhOUPdH9x
	O0bDJIbGlJAsOR+U+Pg3bWYC34Ho2wiFR+9T0IeWty5Alh7RjGC43wwqmRJwfoiX+r9H/tDH2p
X-Received: by 2002:ac8:5d93:0:b0:535:a5f7:d594 with SMTP id d75a77b69052e-5603008d3d7mr55435101cf.35.1797360317639;
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
X-Received: by 2002:ac8:5d93:0:b0:535:a5f7:d594 with SMTP id d75a77b69052e-5603008d3d7mr55434561cf.35.1797360317051;
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:05 +0200
Subject: [PATCH v2 2/4] dt-bindings: usb: ci-hdrc-usb2: allow required-opps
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=969;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PGz4sVq9vvM7Ac1xunh3v3IOgp/ihDElClNd84PtWhA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq1wv+JLI/q1GDqT5+RA9nxjm1aj4tQCOK9L
 TTGQYlRA6OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtQAKCRCLPIo+Aiko
 1WaYB/9LCXXOiJNzTnhl2SoNec7osU2M6HH/vWtHZxinmonVDlgK0dDvmqhifjVTaMcGoYLnt08
 NLb6MLf1eR7KtHhaG1eVD91ebStOX4CXvP47drKk4DSOKpPMvN1Gd1Wbgfa2ZteHquNKmV77LTM
 FwVYhLpM3ZizlDv4Td8ZEnXH0jyT1PZkRlCIcUA+a4pGBiOnZDY0tkYqG0rLFVTKJ2nbHK9wtrf
 QmF52MfO5gLAas7sib1TUCo27gybcRdIcGRLiAOEC7l63vohAar7v2SBcr8k6V37SIG2Knt6Oil
 vg07QaQOC5q7BE96UElCGgYD0IGSOrApId9OwakBVyU+Ffor
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXydpOr/NxdzUo
 JRF+XDGAtSApInc9mIxIgDgrFe7qqr9eGyedY4F2HnP0oKtLIEvM1zUme6jAUghrOmWfPEcYaMp
 bIKaxaUnib8evWAny2gqmmii5sz0BpU=
X-Proofpoint-GUID: cY2u1t5244p73S3aCLzectwCcG3okisA
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b218abe cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Qm_6UhG0NC5SbM6R8C4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX13g2MhyqTGLp
 wrsn0xwGFOGORLZpJMgVgoXP5ThdurwG+qcpq78ourEoFSAms99+vb5hiWdKLpB/kGSN82CwHSD
 WkO4kIVaZ3MRgI3wDY5tZXblSg7qtwexfS0rxU/GP0kxv3Emk+eokzA7O1E7dF9y+ww6DteN8C8
 sgstm3QH7k4iuKqBj0MBUywNq7He/mJL4WpYvFAhId0FLFn4fwdpNOkzhGcRrzjKLWKciz3TDZD
 ieOur8dIrZ6XFHGTjBd2mFpa7l369tFOUhOZCJuO4in1lR9IKIDDLva7PpAO2R+ec1xK2cOvRIi
 upy4vGaSo5k9/opIXLaf+JcBcmPDbZnwL240RqP2i99vWF4h1bK9UmP8OcXMiZTNqbtInHMFbNq
 OFHIxuoaGLNksheonJ4bHEtfPurXpAcyx+EO8S+VGAql+sUobgG132F4kEP2nuyz7kVizTnfPD1
 byoRSggyWoIp7X+5Uvg==
X-Proofpoint-ORIG-GUID: cY2u1t5244p73S3aCLzectwCcG3okisA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

The HSIC instances of the Qualcomm chipidea controllers require the
VDDCX corner at nominal or above while operating (the vendor kernel
votes the corner from its HSIC host driver). Allow a required-opps
entry so the corner requirement can be expressed on the power domain.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 54c8fd070b12..8885f68876bd 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -103,6 +103,8 @@ allOf:
       properties:
         clocks:
           minItems: 2
+        required-opps:
+          maxItems: 1
         clock-names:
           minItems: 2
           items:

-- 
2.47.3

