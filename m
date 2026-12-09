Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801968;
	b=lapfYL9MHvzMWzZrV2yZMm0UkNlUzwl5mjzwHiq9HoIiDLnJkaJRDMTVk/B0VJ5DHxRk
	 z3tX8cfWoucPQtrpcLXt3jC5F3TJyAbQFrmNzIceijqxJgZyF8s6h+fJ+YsdHGPm2Rz4i
	 1aSFqgI9y4VU003Jv2oR/FaO77hAUqjUrKZ9J+yFVlHrHhCxkpZFJzlxnJg50dcD/EWMy
	 aG6QuHM1GGurXXIZ2AV5lsqVrxMWbETzfqF2eTzPfjpA7VJ2Fcr7mjRliZW3PVRpJP0YY
	 ZypQyfVUQXoVvud/F0qKi/0tnDvvT5+5WuCHBEKt8ByGvbl7xt59WOXu/FA94+oaDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
	b=HLbuLkMqIPBX0W1emmNZTOyVIZakVRjA1E5xjzT29X0CrgfaSifEm2A75GlSEKnuSA5A
	 McW7TZPEXcVGV9GDSKCNJy/zxqvOBzllU1aRAOS0HdQMahB5Ort59Pqiep+99/y0qZpJi
	 bVZXEO84lH4WmtH6uAq0UDJVe9Cu15MNhN98CLSWDsJkiPtaZeE1md6z0XfLB4rjB+HzB
	 lbqYlumEFF1BRCWrgZYQ0pRtyiN6TPAXltKT+C4SZZDwJbH1wxzs/OY2c0azKrmwcvF+Z
	 4U2OvQuKlBmn7xbm3qQYSk+f2K2p8V9mGuC+njBPAG3fk/iPV/PHZ1jHc30GQ1iWdgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RODZYTWe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QsW4CtqM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A25B606A32F
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A25B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RODZYTWe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QsW4CtqM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aa9U709113
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 07:39:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zDBBx1oFh5MdEGE1DIH+8TqY
	vVFxAcgTngBIGUPXxsA=; b=RODZYTWeAPS7woSUnhlc2jrQik2KhM+827Xat73S
	st6y7VCgfQ8W0T8eXlAmdjqv/M73NMUCvi3gpEOyGjXCYAFRbbeSYRRhjJryhcmb
	kqoWq6Rx4Cnt9CKDrDfkxKBiE0Qlrc6GlyR3TgapGDKCg1vdzl6dKaQ4V/dFDZ0J
	o1x7UTgLNkvhPmgdml2HTzwB4m4kZZKCCKEpeaDggDJlKdEMP1aQTf9/NNGEC92U
	djobHZJ0iGOT3yCLS7MxpB+JFjcfK/K2Fjaz/DGDEMrsmGLDUNFURlvmPg9YY4qC
	vXZzUG+X7XGxctsHuZ///wTMRh2flX/5qe7JEqg/2hhF7g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh926xy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 07:39:26 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539474efdso164647a91.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796801965; x=1797406765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
        b=QsW4CtqMEkZ6NtlNrbOXgAuTDMwouQtOltHmc+9P00gVA2T5m3BwgLZfSL1IGbMAH9
         8nKNELNrliwg2BnCvV3zi82ijDKegsmHCeCUxj9O0KijPkd+g73KeJBVjb0hDVcq9IIb
         IT3yFOINthtuR4yKcaX5xixmwHHXJn+7OhVvs9x7gqvgxfLHepLGKR61GuFXECL+9Uzx
         nt5VB6T5pkpwdpxAcpnLElfjTZHf4cBTrOql2uMM1m+zZN/hTCdVN+WZCi+2GI3010p7
         5VWS9VFxFDrEq3L+DItGRAVQaXI7FTK7XaB6p3pHutFMipAhJzsEFzOYq6PJEmkddIZY
         USOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801965; x=1797406765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDBBx1oFh5MdEGE1DIH+8TqYvVFxAcgTngBIGUPXxsA=;
        b=yQvXIZwDEW/ihzND7cBrL3vNDBGEx1YIwxiNsoDq5vtv74ulxdf6a/rUqGBDfp3DmN
         YUHiu8GRAfpYf02cblotjLgfiYzTT/U9zq1s/IdIDxhpQ30E9N+UFsAGQv86yNLl1eGY
         uXEsBLrgqgU1gVk5fP8jfqZEEiie///73XrG5y0qzKypUor/CFHYdPJj4QQ4cD0skp7n
         LHJJYsZ83hDcaY0vmd3S9pQo09uB+vClxMSebDVjLs0I4hrri5A9in+UQ/x9GMgxE06Y
         tXwBUy/YXMaQcICtsjC4YIX1GMuOnHgkCvbAWzOQs9m0ShXtW/HKRDHwmKiU2gxGQKvY
         UgWw==
X-Forwarded-Encrypted: i=1; AL+hErFXnUcqtNcFz1BKXmg8UBMcuu+eZvuAOZLEEMFMOG4Sveu0DvnD/PbnpKViQteOXwFLfM5GcVwOq+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzKcCqgODyKizl6IooDQFRzcyoUiLhj5zt2pZq9AJygeznAejP
	JsyVf9KoAB/B9QQqJjWIEDaJHDi3eJqTdqEXs7eQbd7KN6kKL1N/PtuuoLVaSt/5lEoq0xGqv95
	Kj/FaRFJ8bbWCKsnEkSu01XWOskgBUEBwSGYlFO2prbxJ0CipTB1LqwZR3a0pUhQ=
X-Gm-Gg: AZFdTZcas+IjIpmzdBRkYc9PhyJylVzKqBp5shYKhUv5AybgWqtYN3ftuRrs7E/7hMj
	AbMOpWGlbRe7eFffq+TnVZC1kR2RdAEPq1Q+rTGR8sWH3erxiIHL2Gf2xBRMONDVQ5eLOItmmfp
	U2beUjhOujLyX6neeWEG1tajisOXKA4RswVo2+wLlbc8fSE5NtwAs9gzcfwrJJUg6zJZVRu8Ap5
	wRVbGDy7/4XhilSTpWCic4mTsVv4dsyywl4CRaMfirfwx1+ogoo/7iChq5L6Hog2CiTwy8/Qost
	3YaqcdHX0ppXTsbszDFezwZNceM0or5Ws+RcBMT8IBXDFdqELic8MAF7NYvmBEO1korkKWxt8Jz
	2KXoChAbGt2poygQ6fW/q5DbKiA3IWR3qbXRLHzB1qHbk583WL31+o3dHgom/Ap643zPQTp8R0R
	zfO+wVGdENGjcDrhf57GTMWWw5tapWWwzi5aFkNss5AEFp0EgqX1kmcT9Hp0kkfyiqSjWf6+kIm
	ZcujRSYZg3uehjo7wTusrEmkN3P
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr1148426a91.5.1796801965381;
        Tue, 08 Dec 2026 23:39:25 -0800 (PST)
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr1148378a91.5.1796801964843;
        Tue, 08 Dec 2026 23:39:24 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed4esm1130343b3a.24.2026.12.08.23.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:39:24 -0800 (PST)
Date: Wed, 9 Dec 2026 13:09:17 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: eliza-evk: Enable DisplayPort
 over USB Type-C
Message-ID: <axkFpUgd572YC1ER@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com>
 <20261127-eliza_evk_display-v2-1-e4223634aa2c@oss.qualcomm.com>
 <c7f3f408-dac6-400b-b669-327257c2db37@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c7f3f408-dac6-400b-b669-327257c2db37@kernel.org>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1905ae cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cHfECuqq727meM8hbzYA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX3ZmaiBp3b9Fm
 Tbd3J2qo/jy1u3Lj/XH6WKduFWgYj6u10VZg01unG+KmeOL9IUhhbKH1tbs5K1a7zTB3XwUNod4
 wk2tUzXer8nqzKZOd5S7G0nAHJ7yQpO6FKfIXGUntTX45IhQOcWkjBBXUer2WqspcnVh138PVgM
 u7YVOaYUlg+3HNg2hVR082r5DarLu3p698GUJMoCUisbntyKFoYoltT550mppZooxiXb+eguxvz
 jCCD0pJqKse/svI0Ssn0/xlZrkbaFmpgDjkyrQujjJyy1pmgs0iqQAOFbfVPTzanGSQN1yjSplT
 tpLvv09vTr+U+Ti5GEJOumNM7iH+sb+YkcHvHm90vNKC5IJaA+qyZx/5Ks2alT0xLVzmozrMIol
 QsEcvssqk9bvjOAl9bk2vLlN2l4Pt6SmREVUNWzRHY+o3IgpFZ8+zYA/4Uysml+jzy1oRGqsjOF
 sVj6rXnvIRHZ9/RhbKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX8CGq/60l1GZX
 saDxDB4ihzg1oDhtfnPpMDkLUT33Jzd8aPX2E3egFyWix1NUxCdbLZm2+k96o6a5kEppeClocmf
 iGbZACrbhV85Dp4CZ1ukp3OEmFWVxc0=
X-Proofpoint-ORIG-GUID: ZeG4abLCILN7gs9Zg9AUpWsMBoLa91F5
X-Proofpoint-GUID: ZeG4abLCILN7gs9Zg9AUpWsMBoLa91F5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090027

On Sun, Nov 29, 2026 at 10:10:42AM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 06:23, Vishnu Saini wrote:
> > The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
> > Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.
> > 
> > An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
> > connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
> > on TLMM 178, and L17B as its supply.
> > 
> > Wire the pmic_glink SBU port to the mux and mark it as both a mode and
> > orientation switch, so AUX follows the cable orientation.
> > 
> > Tested with a DP sink on the Type-C port in both cable orientations.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> 
> DTS cannot be combined in this patchset and must be split. Don't mix
> patches from independent subsystems when you send something explicitly
> targeting only one subsystem.
> See also: Documentation/devicetree/bindings/submitting-patches.rst

Ok, I will submit the USB driver patch in respective tree,
I thought this is minor change in driver and could be picked from here,
Bjorn mentioned in abother series sometimes maintainers can pick individual
patches from series: https://lore.kernel.org/all/arsp-8KPqD_skD5D@zenbook/ 
> 
> Best regards,
> Krzysztof
