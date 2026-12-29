Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529878;
	b=rEg/vYuhGVNe5Vvdb7n7zDAyl0gcYy7HfIp7ULLiMivhWDwK4cz4s0Qdc9V9FsqE0iiO
	 BULasizoVCrSSPklV3lfPh59PZGwyCbWI+Eoewu6DZPG9PYcmezuLTWpBudOY9APt5nGI
	 NEDpCh3WZWkVsQGnl8JGzh2FlAbaYISLZ0yj/SG09i7qhhWLsrzLnKLJ/cM53Y2aE6Jfk
	 9qXtQTNwcVWqBfVKSPZ1Cf+/SWyM5Rf21A7oQwKMtWoappuaad/LuHiVYvLA90KKLpmMO
	 K4DoVWoW+DHVb65xH/QZ/XbV9vPVMpbLcEO/Fe7rw6sk8sIaloiZz5XdwQ8Pln9tIRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
	b=MO7qyFI7ajYb48dA/EEY21DbDC/CuqxPDFBrrrdgy0mAjbQJ+Pyw9KJ6ZxBQCHNVe69Z
	 pDp9MezAmiWwHMaWLt5/ej7FdWqgRPFEvOs5rcvxj095X4u+/XPzq6huh5Lgk092b4Lky
	 0cfmwKd/M5xH30mmiNXqQ66idh4TDEnCaGxByE4tsRX0XMb5rE/n2PlnAEHAh6WH2LHZ/
	 dAb6fQegYnBb+J+U9VVsbp5r483CmOitPqsqdnOLQkZ2pj64ddYyyypfBhIBGecxNjFah
	 Pzgo/y4ijKD6cw86K28AJL7k3wqZBAZdsmFDMvWBYtvnZXRbdDG9IinF4OWhpiIHJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5F7606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 07:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3m10N1644233
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE
	5CpNJ+VA=; b=esJLCedUYpSToet9Y468Z3C33RYDtxmgzAoOkqMtcalYoRbAQdk
	qp8z21PJfW9HaHNxfS1PKiPe26Bc8ln4xkjzPS9E+anx2ZcGav/KdJkBDiM/kf5i
	C7w3Be9ujMydSEGCC2tOVDGHz7L1u40DZEe7YQcGSDrSC842FQyFHe3fkKc69xg5
	+I0XBjO+sywXbFn5hzpECoiFlIdHLkN81ZR5WqkgV0tRA+3xwW+rD0CgdekX2Qe0
	7JtmvSVz6bjM5J3wIYg7AlawTurqqWjmfZWReMyYEImgohjyeBaCgjvPW1zN+u/w
	bxbII3QjlUNUbyOWgalaYTagfR+6CIF1iNw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3s9vx9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso5735653eec.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 23:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798529876; x=1799134676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=PYEqRfZ6R9Q+tXhKqIsaWUWnzxBLrZ9Lb9BUjtNyLDX7zJMPP/D+hlHKYsMhlmy8nU
         MtGfp2EivaysEJoPP2uwI9jlCztZej/jgV2FjJgvEyHy3oSpGcCrJGpJI1mdTL0//Zaf
         +ch3Wa2xxqr88CBDWdmwQOsmc3wPd61y/s0RS2+YnHkZ4NgCL1DlDDZKuACoA8agppUB
         AiHdFbONfeH9EEtEVUHERcRVlmT0JewRLfIk285rHWP48cNlMmV50gvVlgiDF5FvEJg9
         CXBhisrf6MG2o2mr7cdZhTi4vOVUcrP8Jm7EbG2AdRftGXRBTG8lQ4NjXZbLl2C/x4Kx
         +Qvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529876; x=1799134676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=v5O1a9at7MOcZAqL390B6otIDsiL4+Mainw88m/bupJjBmpxERN52qfmZyj3pLnBIl
         ddwWI6bCrNXrQOT0ohbRfex7iYEWwKJCWEQxKzt4MHMYw1elOGZVkrgHvFTXZ/3ylr9L
         u9thGwh7PaovAN+YD3CUwGiv69Ce5QTGShDIJHXl6dRL5TkGd3jzUWa0awJlmOoOEBfP
         wz5PAtLO3cZoRTLoS7Xkf0tr+yQTQBXY+B+AMh+A6eZb83ccaISvu/1qh317Wkvnu2Ba
         F/+H6lJVY9D7lNiVe/roCk5ifaSrM7FxO5MqjOvjhUN0hLKPmqpvSw4ZL0OdOgICvF/I
         KSUQ==
X-Gm-Message-State: AB4q+uHEMbRdlbrszXsQVwCfVhyfuB9fNd8XxT39UvkWlWkl2UYOXDSo
	gJzOZh9bzaulIV+pw6MO4ZkN/H6faM0VbkYS7LmXuiXMNFFytj/Q1Mgeu8ajLbOVHztNdwFk7y5
	wJBQK7Mn2JSxrw6X/HKhm/OsTLiyuMhRoSjX3x0cRE35yClOeMarJGyYtunEC7k0=
X-Gm-Gg: AZFdTZcwy1z9bDYWUTyJtWg/XGISDvPHYNMze9rh7QBAAi0qa/a7imufKwbnuILwVCp
	MvVwnImdJWbgUqxrfbYkorzJLvz6aLnI0KRmTz0NwXZgxy3MLez1ruckulNeL8selRfMj+p9jPk
	P4qeLnHpqtEIK6KqYCsl7QJbbVm1dTmcA5xVIN0V6p8PLXeo6CUK3Y0z7KNOh8LSX21LSmdNjkP
	diZu+S+WVws2pC9wFBUgGDkGp0NHfsoTVrd1OQ7ULKVGhCpOZOp8jcFvrJy9hFIrN1i8S7KHh2L
	pkNbME+rrk2Z35GGNaTwpemk9emiutLFDVviYZLcqKTl+Yen50bfjyqrBN47HnsuR6HfHrAN22N
	v3S7YnNZBo1P08tjZOnoY8nqVuVO8y6nnrteP/GeiRmPA15N1hIPXaeklM+f06o/uW7Nq0RwoQL
	Sd/XaHZakn88M2
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038848eec.26.1798529875703;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038812eec.26.1798529875064;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
Received: from hu-akakum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm98839025c88.8.2026.12.28.23.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:37:54 -0800 (PST)
From: Akash Kumar <akash.kumar@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH] usb: gadget: uvc: expose frame-based buffer size
Date: Tue, 29 Dec 2026 13:07:35 +0530
Message-ID: <20261229073748.821892-1-akash.kumar@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfXzgP9wPOUlFUs
 zTGWzJB6krBHDnMDsEiDlLhSegpHY0phvKGMyOb+1bnbWquAz78rl1nMRnCI3Vdbp75h1GdzfKN
 6F1WQ/q/roT6ZAvbjZGlESkJ5a7KLUA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX3Yw6OJ3rOL4B
 rGuV6DRgWj4trGV3o+7On5xl5ymO3bSi93lZOapZZ4U43kE9WNqL0inR3J9d5WakPOow6ml/54D
 ydg3tNlxG5I0j3AQQgef8EmTzyw6huMKAzlXivDYQVFndNL/atcx6xKB2V5d7aH1HGuiRyzJJqY
 IILcmPcc0xKVi7Zj9LZCja5035NQI7XEx+qYW/qMNlv2ZgURFKgOKEWpkxtWj/Vf60044qscMSf
 fywunl/QyuHtq9OhBuWWUcq0VmtFDlYMXvrSfrryEaLn1LtMlvP1FpYEePjBQnGcHDEKaYsjPcB
 dY3HgWxNfYCVgfVdhBvGhPBUK+OhXgUk4jEvRhuK9wmJ6mzyqWQGRr9IgRsg2kFlN/eiENe0otS
 hTn2q6BlmNSqv1uSNwGvMcBl9nmw9CCFBA1Qr3ZN3xXke6zahvmN/a2qoHaokZB9MfF4aP+DALz
 CN7QXSIZ5RDuRhDsGQA==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b336354 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=UBqoR1f4FFtwBOWDHVsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: I0ab1NA88O43FdqDyEbbrDE-hHwTNHgO
X-Proofpoint-ORIG-GUID: I0ab1NA88O43FdqDyEbbrDE-hHwTNHgO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290030

- Issue: The frame-based configfs group omits the existing
  dwMaxVideoFrameBufferSize attribute. The platform usb scripts cannot
  configure 4K framebased formats(eg. H.264).
  The kernel keeps its 460800-byte default, and userspace applications
  rejects larger encoded frames.
- Solution: Add the existing frame-buffer-size attribute to the
  frame-based attribute list. No new ABI or store handler is
  introduced.

Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770..86eea062a704 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2022,6 +2022,7 @@ static const struct configfs_attribute *const uvcg_frame_attrs2[] = {
 	&uvcg_frame_attr_w_height,
 	&uvcg_frame_attr_dw_min_bit_rate,
 	&uvcg_frame_attr_dw_max_bit_rate,
+	&uvcg_frame_attr_dw_max_video_frame_buffer_size,
 	&uvcg_frame_attr_dw_default_frame_interval,
 	&uvcg_frame_attr_dw_frame_interval,
 	&uvcg_frame_attr_dw_bytes_perline,
-- 
2.43.0

