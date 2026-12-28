Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451973;
	b=QcdHuivd9jVDcAeBvqmStMGEtlEtbdRVquYf0HqHOyVOSzsIc4OQYAEXZjzzu8ZDuLDO
	 +yNv/nph7lhF8n+v2Ov6K+9H9FAfZqW6Mvc7dV0tv8JdtlNeS6m9Uj7J0fsHYEo8F8MAW
	 PBzHwBpPAQDDcV5leZhDZmlyiLSBp2VHEZBCbL64wmQQaaF5y0EXEoU5DMDpqlDmzeByn
	 RK2R3hD8xQNVGjkkg492BbwQh8Bml4RoXzEDyAUrzrZwSeIihQxwGxTUP8CD9JIJWC5Lf
	 XP4Vwxn/+Dio9MxsFSBodkvF4i0x0Wf/2JIkGMFVKE7ckcXCIJijgqzRCnFj4MbVfeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
	b=IK3y+E8IZL2lT/VRGDVxZmfstXnMkkIEer8YIGtUmi0mcgcwwusAaYZtOvq+3w4TUxfd
	 0B3O+yNdX7Ugpxzj5quf/MLGLwLU9omlKHflqwsgMGw9DG4KfpakRaupeNVFqcPmiVCXX
	 Dj92rHoZ9SDeOcGNVgnS9/HEZ4GSICvXXFJBGGMKFoeA5KsJV9rwgBdxyOawCXDEkwrC/
	 Fme5WPUSwIgNDS/93UIKI9gua0jEtVu4DKL0w4LVGGGcr3el/PpICyluvV28ofhFU3z3o
	 YESREmf1pllUs9EFP/mnlkKZCasHfHYTovGtQT8jeSP8R3gnth/Womq2kTkzqSkrXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG6cNhOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmK38gtU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A53E606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A53E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG6cNhOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmK38gtU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pSaW2618652
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=; b=aG6cNhOvvP20dfH8
	ibjCOzKg3flElpwO6Vq8H/qrP/kF3dft/JXKFEJ16h2wFnP4LHdWFI1AHVMmzGL6
	H0fUUgGwGLFwM1/t7X4MAN4NjxrhnQo6IyWIhgEYkBtzbNlABUpmWGSFDRuf9sif
	HHOWgyKwogxv5P50EEDPK5tLxkJpkAb+kRRifZ/hjwb+Wr0hH15n+3na6/cZ6B4m
	VezG/fHh4QftYRf6YRwMm0yC8iu8BpsyPPz3VOBEzJv1ATUWeAhrWAwI5YijxXY9
	068Z5XrzzHGRB3mJAnVwFwxsXqifcso3uza5EqTBRcV96+1WYuZWhPKOsr+ybPJk
	co0eig==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0vrke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso1800161a91.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 01:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451971; x=1799056771; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
        b=fmK38gtU/9f8NXfQsj5lLQbbe7v2D+Ieyr0+XDEJgzKEqt+bSTZ+silq8Mp3rqI4Eg
         5Ik+KORV0GAZKVZKB3faMfRCvQ/dGyD8Tv5zDpaMEDH2uwaHgmAOQt1Q1Dcg9mKBt5VY
         zVlXOmywyH7Nc5IRNv7fT+nNpbq/JQ53zK6x382BKQH47RngxLSRnfTJZTIDoExDESi/
         1Fc5ePSkIZ1ehRa75CAHRL0L29jCeGqr94Dzld4V59xT01XB9TU+KQekw2Jp7iJRCE2g
         aIt5MCh5e2UYzzHReZi3NoodKLZZUDaC/44C+VfKAhiNU+F4JNKy70sA2Jbtq23O/m6g
         jMfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451971; x=1799056771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
        b=obC18JWV/4I+W1cFYQMkTUn99zbv7fWhPYqWCpq199AEG+HyJG5x1QsWXfSXwjypuD
         Fh+b28W6Zxa0+rQl8TGwZpNywxcG04/QXIJS79Nx49UdaJE4Ntd4XzksIQmWSEh6Fsvz
         LTQxzo9rEOSuoXn4umPerDFyCgrDZaNr8NdGtnNyLQo17vv0R+OhmjEyaH7OGpha3pzL
         P+2cCjXNB7XgJjdv1MwwZTZVvr/ZzNa0SLVPfAm67DpnAHPryVnwBaS11Gcrw8MlqVBB
         usPAKAfjvxgDoFhTU+tVx0UXJ1mwj8uxeAWgDtJTy4LBwj0MLsFMDqdJSo5n92v2irMY
         rjzg==
X-Forwarded-Encrypted: i=1; AL+hErHriPzvqGdhRCRjuzlON0mJ2Ohmu521ZjIeXnyqENM8x0X6sIiWVjA5/+M+Yb05WlQcdbZB7/4mYF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxvI4yQhaXFS8pKRYlzwway68Ab3/kprZWUYxZ/+kmIjgYFcLL
	ZUHrffWshwrBdJU8kFlhbWm5HbC89dUBrY8u0RRaoo7LSrh51fWJqeNVrbGWAgi6TriwXiaGapN
	GBaZbQzhLRv9W64nvJdS6aagOdtxEvsc16AYYKXZ287IPW7ZCd38eDftcvcmQhw==
X-Gm-Gg: AZFdTZf3QPOAr/jIv1vlDxqLGQSXEBy2sU7+l/acYz7SWIEZrSG17fy83ktNzsSk+7Z
	Oj4pdMrBl9Hesz/dnelWEpr7k9bM2h6SPfY4RLppNmgxW0l7tvlOSPMw7WoFCoa+LPtktOExJzz
	twE8UEUwwMn7gNxrGiYTAGtbNBinYpWa8SnWRgAc2l3babpuMCmIILTMGl3MOHkj2LuwCM2fCGP
	rgtB5+MJbj8wbT0Xd/1wAWBSw7aIjjziYwiEjiBggpJVRwi/0LsYmsSf6OFoM0x3Lt72qMVE5sz
	ItxGtVNmNqACxmQD6MGJX+LL6rPj9iRhmbbSgYGQnG6eoIfszVJNO8Sp+XLsHWTLK3QNEsqbtXu
	6ChWnPkNq6vo3RzLsGpqVAXefxHd6BLSQcL4iORq+W5UTXhg+ugmXrD6K2Tw1UeVFPhGNdGVZk8
	xQWCEXv/PrBlISEw==
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr15067569a91.13.1798451971178;
        Mon, 28 Dec 2026 01:59:31 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr15067556a91.13.1798451970674;
        Mon, 28 Dec 2026 01:59:30 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:30 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:29:03 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: shikra: mark Type-C port as wakeup
 source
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
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=1228;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=glPyyVttRJf5JS8yMMtw67ikjXpmBJE8ADx2YP0TUlI=;
 b=1Jo/WqMYBnOSAuKFUXEGUlG/VQv0RjnTk9HTeSGmP+rHdtYk1le5kYnECjs+G8f9NR4fy91rb
 4hfLhjaqy0AA+8dsCGlN4/ko4UWw08IpCv8KBORc4mTHoEdlszqZZ7G
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b323303 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=q1YP9pBv3rlzRUsfnmUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX0UceXhQ/Hpqj
 5aWVUL/sheeLlwdJLT+yPOIcqysN3c58i0cuSk9MVeELSQpmZqrAiI/FuXYZUb9TiRIib9RrECf
 XE0wknDrkz2nSfapDksQ5GnOATYEO09l26h5X+UJEzIB9kvEY2lFog0HmmtLTGpIaAVbDZQjKa2
 9S0LNG7rILcgsudcl4+P4cCX74qs2aRLtQCV6sAseoYAVQMwc9cn9ZHMBA4ZQtGMkwjdlKbQta5
 /0rIUFFM+s3t7LA0GobNsmtYJjelQyrI8plSqFZ9EfTcsVYLbyYRCewQGVojKL/AKY80VzMGFFc
 s2WvDd01H/G8fEK4I21mPI9o8qbuumYtXZdz/7GHeT7R4YOXthgNRli/PagTWm+aRL30lsKbr+Z
 bdT8+wKjxPVp1+D8x2NWLKIl7KjZFg10UNQocfgUPy36wek4cFF5q1DQVNX/6jPG18O0Tko+gC1
 0R3QKTsbmE38/R6SG3A==
X-Proofpoint-GUID: egffp4BUb5eJ1FpehB5fvp5NQzL95sgH
X-Proofpoint-ORIG-GUID: egffp4BUb5eJ1FpehB5fvp5NQzL95sgH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX5ggq5koYYy57
 2AFfcmEZy/k+mVeRxxbBfF+qZ0FCivsoEZvoLEahZRB/KThA9JPJJBCHbI2YBGaTEMuMTNBg+bZ
 CUs44GG269N7/G10XtY24yGWa1GbyQM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038

Allow VBUS and cable attach/detach events on the Type-C port to wake
the system from suspend, on Shikra CQM and CQS EVK boards.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts | 4 ++++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..600df7014a74 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -56,6 +56,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&pm4125_typec {
+	wakeup-source;
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..1d6510dae499 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -52,6 +52,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&pm4125_typec {
+	wakeup-source;
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;

-- 
2.34.1

