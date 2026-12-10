Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889490;
	b=t3FOKCMAIIVtHQeMaSAc3evsDWzwoujMlQjsp7/is48Vr5KQm5cn65dFG4xVDGI+nPDP
	 TnUZETKYFgn4RPt+fkcCyyHVxMcnOZYPMupbuOZ9KiDmhSKnoaZtWvxfkVvjoARrFzfNF
	 Gt6OsSUT4lWRCdsY2lwdufpk57nzBLLypxvJwjLuql4hMyqbqoQbcRrPdUKYjyWQktvDe
	 WRRaQA3BxxV1AxfQ/DwSRjaQYKrhUdV3bKkjTzG+oxO1lYrtweI1J50+6seDRkwX5b8g8
	 PjXiZNmKa9FY8djwRRdMm8LpX+D+ocrZmwBiWGDwtGhXlTOT2hTjidMJMOYWxxfogWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cm8lSqn6x3ZgP1zdD2G6yDyC7YPA7GhfNf1SjFylBWs=;
	b=V70Z6eQ1cq45zqRwLeFYSMTVGoj//T6aLZ/3lkqKHO5VLkPCpLP4tKLreSwcYhw0QCUZ
	 L4917af9vZFgMS+HUDDNp7ldDSEG+FjhsRubU4qY3CPA8cUPExRVWNcb0jE4wKaA+b1gO
	 81b5PC1FJ+ANQwbPz6zvALheg4tgirsOTOlyd+8vassBLe2FThEeG9hgWnigEfBdNYsAC
	 l6oQ59oTBCPCnfknQXkGqPk4LXomyPum19TUMInAybO6boHkR++gFRt8WKV6LZkpGVHP8
	 I4UjN7lSqrMkIhIZFHVY95JTCsvnuxNf+bIbi8QNShYGZfaNevpgfcwi5o+DA5ISatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsRNbZiU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=euRKAcYC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F68C606A323
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F68C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsRNbZiU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=euRKAcYC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA60cHq235149
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cm8lSqn6x3ZgP1zdD2G6yD
	yC7YPA7GhfNf1SjFylBWs=; b=XsRNbZiUGSMYdjtY+uYMeKuykyzE47O1IZmwSE
	TWGo9wcdpXw5RT46b7SQgrCeoFGBdi9e7q3erz19Rqwv/aRC6ilLFJRCqi/dkBXH
	gMjt3n4QPeyRr9v1KZ8M1e7KhlbapAkc0fBIJaKycfW3nYnGu9iL3DV9G6NcuhBs
	kthM+Qi0zKBEuKCmQI0nSRJT+H2drtkS14nHgIYXP2/8VGznL6ykutFadbMIsbgW
	9Q6EfCT6pM3VOJLOaqzguBMymRiy2bPxu/0wOGEE7v259oWRufv6GP8Am1XyJ9+B
	rYj4oRhtcGLQE2QBoK9YJ19LhsG98NNi2KxOJZDK4C5guctQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkpad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:58:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2701649a91.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 23:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796889488; x=1797494288; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cm8lSqn6x3ZgP1zdD2G6yDyC7YPA7GhfNf1SjFylBWs=;
        b=euRKAcYCL/8+F5KMSu8fjYtnTGnHWxYm5ujfju+22mQZVVpfcuqktkvJ2vHJo7ve1s
         gBa9A+dyCZ4kMe+SzRPcujWWSXOwIHrQdwKvUgUdpXlVY5f207RQF4r2RFcwS79dJN/R
         KLl+onG0HGgrCMKsEidpCMXRaJB5cIw0490pfApob8XaHj5YdHkqjRH4BL3UcdfEp0SM
         iV/HIkoXS3+LEkEUaD+6jRrzBGumJs4C0mx4sVpKncfzeBmW/dgi5kb6d+Z3DeLPP5rq
         4d9Sf9hqzXrtgKPDynouz2iU9OR47OXkI4sX2ZjJDqA16A9esFm+X+AAT//u3ZHgMxb0
         0kwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889488; x=1797494288;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cm8lSqn6x3ZgP1zdD2G6yDyC7YPA7GhfNf1SjFylBWs=;
        b=227cw2V0hpzbM5KweN4HGnXM+KcQCTZ0Mpm3hcEHN8ZaQGeXCiULpTBh7lJbddpYjt
         2XPZa2V2JXM/8QkFnCCgmZDrR1UoaMm0AY+DsSqZTcPmxbwb8o0mmRFdKRs+FtTCXXZS
         YOV3DldZjuwp+Wdc4ffSxsd3tI2waeBmmnVIvFeTX2S9azuMqmbUKT1wIGK0jpj+BKZU
         jFRpjd/rhPmCJQ96CpOsHwlAM0o+se+LNmT6LLfT9I/sfRjzUEW7xZHNaMHN4u3mLz0b
         M9c+4wTvwJ9tV5tH6RXKuuxowPKg0QcOvWKEigzeMEGXqp7Sbal5vjKe6Px40ALhyeoY
         MIZw==
X-Gm-Message-State: AB4q+uGqYlxJl7EkKgvU5REA8HgHa90oGq1QPg6T8Bg1JErvsFKNFkdq
	wxTQqH+hBv0F3IDfs8UFsye/4V9H3TlsdP31bjhX3+IMTVKEKCskHeqeurE7CLtntWWBL9tgJwz
	rQIW5KseSvTQLIUzGPMkvxe3EtN6BEXktzVuDcGKOi4h3lVfedtZ9EHNS07U4IpwJVir4xUY=
X-Gm-Gg: AZFdTZcalniha232nhD0YhO49VmKWgNmhrOGV04ODseU+BHU3JO2naGxiZwiq11ksWk
	kN/Z+spX6bV5bSUOK12gHE5ehTBOQIAl7hDCZcAyfMnVORr9P/GVVjIWKa6G+mz0ckVB/LGMc4o
	GQQEcjN+ttDEKOJGpFzRJeY4ERSZXzSabjHCxaEI7AFIxNgiLPqnoiaDsGITzoDn9hu7nA2pEyp
	6VGDa9heJ0FoimFF62ujVD2wyqikRVFEzyQIk3/5Qzg+eg1jchdpp5W7dsUJOU2BPV5ivaiT2F8
	hnEDTHYVVzwAlg3Gdgm3SSKihd82xOnqYOukk7dlKy93jNzWP+gKOlTQZwpc5UIBMBZZFnSU6Kt
	o3nbUsGb8ykuWSBq5VTwjO5N3tVzTDPj+twN+mbp0guMl/CgZDhtKHW4tzagB4sKvKIv5IvdJsX
	XqUENcM3ASi9QpOhr2H8VAV+o3aj55RDd7BOQJtiyXKNU=
X-Received: by 2002:a17:90b:5710:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b86f508224mr5053994a91.33.1796889488444;
        Wed, 09 Dec 2026 23:58:08 -0800 (PST)
X-Received: by 2002:a17:90b:5710:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b86f508224mr5053965a91.33.1796889487695;
        Wed, 09 Dec 2026 23:58:07 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f92d856sm1376475a91.3.2026.12.09.23.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:58:07 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:28:04 +0530
Subject: [PATCH] usb: core: hcd: Remove unused set_mode() of
 PHY_MODE_USB_HOST_SS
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
Message-Id: <20261210-hcd-remove-setmode-v1-1-b1f6e77609cf@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAItbGmsC/0WNyw6CMBREf4XctTcp5aX8imFB21upoRRbIBLCv
 1vExMUsTjIzZ4NA3lCAOtnA02KCcUOE9JKA7NrhQWhUZOCMlylPGXZSoSfrFsJAk3WKMC+uggv
 F20wSxOHoSZv39/TenBxm8SQ5HU+/hqfXHG3TWfvL6uRUsRJt6xfqe5TOjt2KR6LP6BWrTOdas
 JusCgHNvn8AmtvU5ccAAAA=
X-Change-ID: 20261210-hcd-remove-setmode-458b2bd2a3ce
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796889485; l=2603;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=1H2v7qWxDAfPV9RGsatxpxuXSldzS0Ak1BgNG36Vq10=;
 b=nGy3HQuSz1joNcsYVxZs7wV94d8YGMSy6eHZdTqREfqu/Sc0IuB3zuRFgu/6GFQZXjJYX8MkB
 kKXW6M+ayjxDOoWDsgv1i8YB04O0Igxz8qXCrH1VGpAjKq6BB6FAQ87
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a5b91 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jn2ha7fZ0CM2dyH5MqcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: HUKvxsI4YtCvie9rDDFE4rTbt1VaDL43
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMSBTYWx0ZWRfX1kBcusjvr6CQ
 tRp/tSVUXlnt/2EMJxZgn/j8LEX+dheY2OJGlUlDJ3bnq2v/dOnhMl1zG8d9tcmjPmJ4cHotKyA
 OcDWvnDmMPB4nw8Ij0XHa5DcRbHBVpI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMSBTYWx0ZWRfX3BeCBEFXXfA0
 DLIJltL+ngz4CV+RnBcAB3GRhCdZzwShN7zAX3J3Ve3M6eyFO8IZ05JKbTkcIB95/gmUSDMQbt6
 AgXBQ612aMHjv1ezma4B/9AzcX0TGDSbeaWL9acVJaTO1ZH4nZt8puYsHwVvYdUQpqj6QjAayRq
 yulawLoecenV2feHnZ0HuUuZBZN817aDOP+rQ9unLey0W7AmWxApQc6RelTI/sRWBcrqWzB+ODg
 oVFq4Q8ifXufydqf58x+uXHBPww3miF+f+hicfB5gItn/+ZWp8bXpp7173238oyDFU65CP/LoPx
 ILH8F+3in+tbRQAQstcKcd7U7evaJnhqH/UcA3lCB/99VLMcquG7SwFTAgxonMFvo6ZGK5FmQaa
 GsV74dh126qNeW8rz/k/O+npatIplklmLzUS2ZDFNS/Ik95rDxituaFXEfoWr0MlIMuDiBAr6pQ
 6hP0qDutXKo3mujCnAA==
X-Proofpoint-ORIG-GUID: HUKvxsI4YtCvie9rDDFE4rTbt1VaDL43
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100031

Currently, the in kernel users of PHY_MODE_USB_{HOST/DEVICE}_{LS/FS/HS/SS}
are as follows:

- Qualcomm QUSB2 Phy driver - relying on controller to provide LS/FS/HS
  information.
- Qualcomm QMP Drivers - relying on controller to let know if the device
  is enumerated in HOST/DEVICE SuperSpeed mode.
- Marvell a3700/cp110 comphy drivers
- clk-en7523 driver to know if the target is in device mode or not.

For the clk-en7523 driver, since the code only intended to check if the
controller was in device mode or not, PHY_MODE_USB_DEVICE_SS was not
necessary and it was removed in [1].

In Marvell drivers, both the phys mentioned are USB3 phys and needed
information on whether phy must be programmed in device or host mode.
And hence PHY_MODE_USB_{HOST/DEVICE}_SS was replaced with standard
PHY_MODE_USB_{HOST/DEVICE} in [2].

This now left only the Qualcomm drivers needing these speed suffixed
enums. But Qualcomm Phys rely on dwc3 core and not hcd for getting
mode information.

Since the existing users (clk-en7523 and marvell comphy) don't need HCD to
set the mode to PHY_MODE_USB_HOST_SS and Qualcomm drivers don't rely on
HCD for the same, remove this redundant code from HCD driver.

As a follow-up, for Qualcomm Phys (which are the only ones that then would
need to know mode and speed information), there would be phy_opts and
phy_configure implemented to cover all cases from Qualcomm Glue driver.

[1]: https://lore.kernel.org/all/20261128-clk-change-phy-modify-v1-1-fa6809007198@oss.qualcomm.com/
[2]: https://lore.kernel.org/all/20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com/

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/core/hcd.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
index f7def9b116e0..f5f5d9d145da 100644
--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -2829,10 +2829,7 @@ int usb_add_hcd(struct usb_hcd *hcd,
 			return retval;
 
 		retval = usb_phy_roothub_set_mode(hcd->phy_roothub,
-						  PHY_MODE_USB_HOST_SS);
-		if (retval)
-			retval = usb_phy_roothub_set_mode(hcd->phy_roothub,
-							  PHY_MODE_USB_HOST);
+						  PHY_MODE_USB_HOST);
 		if (retval)
 			goto err_usb_phy_roothub_power_on;
 

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261210-hcd-remove-setmode-458b2bd2a3ce
prerequisite-change-id: 20261206-marvell-comphy-phy-modify-73f4fb09c75b

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

